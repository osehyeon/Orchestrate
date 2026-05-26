#!/bin/bash
# Orchestrate - 프로젝트 attach / detach (심볼릭 링크 기반)
#
# orchestrate의 팀 구성 능력(CLAUDE.md, agents, skills, templates, settings)을
# 임의의 프로젝트 폴더에 "붙였다 뗐다" 한다.
#
#   - global(~/.claude) 오염 없음 — 링크는 대상 프로젝트 안에만 생긴다
#   - attach 시 대상 .gitignore에 "링크 무시 블록"을 넣어 링크가 대상 git에 안 잡히게 한다
#   - detach 하면 링크와 .gitignore 블록이 사라지고 프로젝트는 깨끗해진다 (탈부착)
#   - orchestrate 본체를 고치면 붙어있는 모든 프로젝트가 즉시 따라온다 (치환/전파)
#   - orchestrate는 자기완결 repo → 다른 컴퓨터에선 git clone 후 attach만 다시 실행
#
# 사용법:
#   scripts/link.sh attach [project_path]   # 대상 미지정 시 현재 디렉토리
#   scripts/link.sh detach [project_path]
#   scripts/link.sh status [project_path]
#
# 예시:
#   cd ~/work/new-paper && /path/to/orchestrate/scripts/link.sh attach
#   /path/to/orchestrate/scripts/link.sh detach ~/work/new-paper
#   /path/to/orchestrate/scripts/link.sh status        # 현재 폴더 링크 상태

set -euo pipefail

# --- orchestrate 루트 해석 (이 스크립트 자체가 심볼릭 링크여도 동작) ---
SOURCE="${BASH_SOURCE[0]}"
while [ -h "$SOURCE" ]; do
  DIR="$(cd -P "$(dirname "$SOURCE")" && pwd)"
  SOURCE="$(readlink "$SOURCE")"
  [[ "$SOURCE" != /* ]] && SOURCE="$DIR/$SOURCE"
done
SCRIPT_DIR="$(cd -P "$(dirname "$SOURCE")" && pwd)"
ORCH_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; BLUE='\033[0;34m'; NC='\033[0m'
ok()   { echo -e "  ${GREEN}✓${NC} $1"; }
warn() { echo -e "  ${YELLOW}!${NC} $1"; }
info() { echo -e "  ${BLUE}·${NC} $1"; }
err()  { echo -e "${RED}오류:${NC} $1" >&2; }

# orchestrate 안의 어떤 경로들을 대상 프로젝트에 같은 상대경로로 미러링할지.
# 원본/대상 상대경로가 동일하므로 CLAUDE.md의 상대 참조(templates/, .claude/agents/)가 그대로 해석된다.
LINKS=(
  "CLAUDE.md"
  ".claude/settings.json"
  ".claude/agents"
  ".claude/skills"
  "templates"
)

# 대상 .gitignore에 "관리되는 블록"을 넣어 위 링크들이 대상 git에 잡히지 않게 한다.
# 마커로 감싸 멱등하게 추가/제거하며, detach 시 깔끔히 사라진다 (탈부착 철학 유지).
GI_BEGIN="# >>> orchestrate links (managed by scripts/link.sh) >>>"
GI_END="# <<< orchestrate links <<<"

# 관리되는 블록만 제거 (파일의 나머지는 보존)
gitignore_strip() {
  local gi="$1"
  [ -f "$gi" ] || return 0
  awk -v b="$GI_BEGIN" -v e="$GI_END" '
    $0==b {skip=1}
    skip==0 {print}
    $0==e {skip=0}
  ' "$gi" > "$gi.orch.tmp" && mv "$gi.orch.tmp" "$gi"
}

# 링크 경로들을 ignore 하도록 관리되는 블록을 (재)기록
gitignore_apply() {
  local gi="$1"
  gitignore_strip "$gi"
  {
    [ -s "$gi" ] && echo ""
    echo "$GI_BEGIN"
    for rel in "${LINKS[@]}"; do echo "/$rel"; done
    echo "$GI_END"
  } >> "$gi"
}

resolve_target() {
  local t="${1:-$(pwd)}"
  [ -d "$t" ] || { err "대상 디렉토리가 없습니다: $t"; exit 1; }
  (cd "$t" && pwd)
}

# 이 링크가 orchestrate 본체를 가리키거나, 끊긴(stale) 링크인지 — 즉 우리가 만든 것인지 판별
is_ours() {
  local dst="$1"
  [ -L "$dst" ] || return 1
  local tgt; tgt="$(readlink "$dst")"
  [[ "$tgt" == "$ORCH_ROOT"/* ]] && return 0   # 현재 orchestrate를 가리킴
  [ ! -e "$dst" ] && return 0                  # 끊긴 링크 (orchestrate가 이전됨)
  return 1                                       # 살아있는 다른 곳 → 우리 것 아님
}

cmd_attach() {
  local target; target="$(resolve_target "${1:-}")"
  if [ "$target" = "$ORCH_ROOT" ]; then
    err "orchestrate 자기 자신에는 attach 할 수 없습니다."; exit 1
  fi
  echo -e "${BLUE}attach${NC}  ${target}"
  echo -e "        ↳ ${ORCH_ROOT}"
  mkdir -p "$target/.claude"
  for rel in "${LINKS[@]}"; do
    local src="$ORCH_ROOT/$rel" dst="$target/$rel"
    [ -e "$src" ] || { warn "원본 없음, 건너뜀: $rel"; continue; }
    if is_ours "$dst"; then
      rm "$dst"; ln -s "$src" "$dst"; ok "재링크: $rel"   # 우리 링크 또는 끊긴 링크만 갱신
    elif [ -e "$dst" ]; then
      warn "기존 파일/외부 링크 보존(건너뜀): $rel"        # 실제 파일·외부 링크는 건드리지 않음
      [ "$rel" = ".claude/settings.json" ] && \
        info "  └ 팀을 켜려면 이 파일 env에 추가: \"CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS\": \"1\""
    else
      ln -s "$src" "$dst"; ok "링크: $rel"
    fi
  done
  gitignore_apply "$target/.gitignore"
  ok ".gitignore 블록 등록 (링크 ${#LINKS[@]}개 무시 — 대상 git에 안 잡힘)"
  echo -e "${GREEN}완료.${NC} 대상 폴더에서 ${GREEN}claude${NC} 실행 → 팀 구성 활성."
}

cmd_detach() {
  local target; target="$(resolve_target "${1:-}")"
  echo -e "${BLUE}detach${NC}  ${target}"
  for rel in "${LINKS[@]}"; do
    local dst="$target/$rel"
    if is_ours "$dst"; then
      rm "$dst"; ok "해제: $rel"
    elif [ -L "$dst" ]; then
      warn "다른 곳을 가리키는 링크 → 보존: $rel → $(readlink "$dst")"
    elif [ -e "$dst" ]; then
      info "실제 파일/폴더 → 건드리지 않음: $rel"
    fi
  done
  local gi="$target/.gitignore"
  if [ -f "$gi" ] && grep -qF "$GI_BEGIN" "$gi"; then
    gitignore_strip "$gi"
    if grep -q '[^[:space:]]' "$gi" 2>/dev/null; then ok ".gitignore 블록 제거"
    else rm -f "$gi"; ok ".gitignore 제거 (orchestrate 전용이었음)"; fi
  fi
  rmdir "$target/.claude" 2>/dev/null && ok "빈 .claude 제거" || true
  echo -e "${GREEN}완료.${NC} orchestrate 링크가 제거되었습니다."
}

cmd_status() {
  local target; target="$(resolve_target "${1:-}")"
  echo -e "${BLUE}status${NC}  ${target}"
  echo -e "        orchestrate = ${ORCH_ROOT}"
  for rel in "${LINKS[@]}"; do
    local dst="$target/$rel"
    if [ -L "$dst" ]; then
      local tgt; tgt="$(readlink "$dst")"
      if [[ "$tgt" == "$ORCH_ROOT"/* ]]; then ok "$rel  → 연결됨"
      elif [ ! -e "$dst" ];           then warn "$rel  → 끊긴 링크 (re-attach 필요): $tgt"
      else                                 warn "$rel  → 외부 링크: $tgt"; fi
    elif [ -e "$dst" ]; then info "$rel  → 실제 파일/폴더 (링크 아님)"
    else                     echo -e "  ${RED}✗${NC} $rel  → 없음"; fi
  done
  local gi="$target/.gitignore"
  if [ -f "$gi" ] && grep -qF "$GI_BEGIN" "$gi"; then ok ".gitignore  → 링크 무시 블록 있음"
  else info ".gitignore  → 링크 무시 블록 없음"; fi
}

case "${1:-}" in
  attach|on|a)  shift; cmd_attach "${1:-}" ;;
  detach|off|d) shift; cmd_detach "${1:-}" ;;
  status|st|s)  shift; cmd_status "${1:-}" ;;
  *)
    cat <<EOF
Orchestrate link — 프로젝트에 팀 구성 능력을 탈부착 (심볼릭 링크)

사용법:
  scripts/link.sh on  [project_path]   대상에 링크 생성  (= attach, 기본: 현재 폴더)
  scripts/link.sh off [project_path]   링크만 제거       (= detach)
  scripts/link.sh st  [project_path]   링크 상태 확인    (= status)

링크 대상: ${LINKS[*]}
EOF
    exit 1 ;;
esac
