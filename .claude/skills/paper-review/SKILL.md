---
name: paper-review
description: Use this skill when the user wants a research paper reviewed/summarized in the user's preferred 기승전결 + 한계 format. Trigger on Korean cues (논문 리뷰, 논문 정리, 논문 요약, 이 논문, 기승전결로 정리, 발표 준비, 미팅 준비, 셀프 리뷰) AND English cues (paper review, summarize this paper, review this PDF, self-review my paper) — typically together with a PDF in context or a clear paper reference. Four sub-modes: (M-HTML) self-contained dark-theme HTML for sharing/presentation (default for "발표", "공유"); (M-MD) Markdown for personal quick understanding (default for "미팅", "5분", "빠르게"); (M-EN) English prompt+output for English papers/audiences; (M-SELF) critique-heavy mode for the user's own paper before submission (trigger on "내 논문", "셀프 리뷰", "제출 전", "ICLR/NeurIPS/EuroSys 제출"). The skill also supports "give me the prompt" mode — if no PDF is in context and the user wants to copy-paste into another LLM (Claude web, ChatGPT), output the raw prompt block from `templates/` instead of doing the review. Do NOT trigger for: code review (use review template), general paper search (use research template), or paper writing assistance.
---

# Paper Review (사용자 표준 양식)

연구 논문을 사용자가 정한 **기승전결 + 한계** 양식으로 리뷰한다. 아래 핵심 원칙·모드 규칙의 결정 근거(왜 멀티콜이 아닌가, 왜 이 4모드 분기인가 등)는 `references/critique.md`·`references/recommendation.md` 참조.

## 핵심 원칙 (3줄)

1. **기승전결 4섹션 + 한계** — 추상어 금지, 구체 지시로 분해.
2. **단일 프롬프트 1회**로 충분. 멀티콜 분해는 학생 시나리오에 과잉.
3. **평가 기준 명시 + 자기 검토 1줄** — Self-Refine/G-Eval 기준 ~20% 품질 향상.

## 모드 선택

| 모드 | 언제 | 출력 |
|------|------|------|
| **M-HTML** (기본) | 발표·공유용, 다른 사람이 봄 | self-contained .html, 다크 테마, 앵커 네비 |
| **M-MD** | 본인 미팅·이해용, 5분 컷 | Markdown |
| **M-EN** | 영어 논문 깊이 리뷰 | English 프롬프트 + English 출력 |
| **M-SELF** | 본인 논문 제출 전 셀프 리뷰 | M-HTML/M-MD 위에 비판 강화 add-on |

모호하면 사용자에게 1줄 확인: "발표용 HTML / 본인용 Markdown / 영어 / 셀프리뷰 중 어느 거?"

## 작동 방식

PDF가 컨텍스트에 있으면 → 아래 양식대로 **Claude가 직접 리뷰 출력**.
PDF가 없고 사용자가 "프롬프트 줘" / "복붙용" / "ChatGPT에 쓸 것" 류로 말하면 → **프롬프트 블록만 출력** (사용자가 PDF 첨부 후 다른 LLM에 복붙).

## 공통 본문 구조 (5섹션)

1. **기 — Problem & Background**: 무엇이 문제, 왜 지금 중요한가, 선행 연구의 미해결점
2. **승 — Approach**: 핵심 아이디어 1문장, 구체적 방법, 기존과의 차이
3. **전 — Key Findings**: 가장 중요한 결과 1~3개, **정확한 수치 + 표/그림 번호**
4. **결 — Implication**: 분야 의의, 후속 방향, 실제 적용
5. **한계와 비판**:
   - (a) 논문이 인정한 한계 — Limitations 섹션 인용 (페이지/섹션 번호)
   - (b) 리뷰어 비판 — 각 약점마다 논문 근거(섹션/수식/표/그림) 명시
   - 평가 항목: 참신성 / 실험 충분성 / 차별성 / 일반화 범위
   - **약점 최소 3개**. 장점 나열 금지.

## 청중·표현 (공통)

- 청중: **타 전공 대학원 1년차** (이 세부 분야 기초 없음)
- 전문 용어: 첫 등장 시 1줄 정의 (영어 병기 OK)
- 핵심 개념: 일상 비유 1개
- 수식: 글로 풀어쓰기 (표시는 OK, 의미는 글로 한 번 더)

## 정확성 (가장 중요)

- 논문에 있는 내용만 사용. **지어내지 말 것**.
- 출처 모르면 "논문에 명시되지 않음"이라고 적기.
- 수치·주장 인용 시 **섹션/페이지/그림·표 번호** 동반.

## 자기 검토 (작성 후 반드시)

1. 모든 수치·주장에 논문 위치(섹션/표/그림) 인용?
2. 한계 (a)(b) 모두 있고 비판 최소 3개?
3. 1줄 정의 없이 처음 등장한 용어?
4. 일상 비유 정확히 1개?
5. (M-HTML 한정) 모든 SVG 텍스트의 추정 폭이 부모 박스·viewBox 안인가? `text-anchor`가 명시됐는가? 화살표가 글자를 관통하지 않는가?

빠진 부분만 보완 후 최종 출력.

---

## 모드별 추가 규칙

### M-HTML

- 단일 .html, 외부 의존성 없음 (CSS·JS 인라인)
- 다크 테마: bg `#1a1a1a`, text `#e0e0e0`, 강조 1~2색
- 섹션 헤더에 이모지 1개 (기/승/전/결/한계 구분)
- 핵심 수치는 카드 형태 (큰 글씨 + 한 줄 설명)
- 한계: "논문 인정" vs "리뷰어 지적" 색 구분
- 상단 anchor 네비 (기/승/전/결/한계)
- 가능하면 방법 흐름은 간단한 SVG

#### SVG 안전 규칙 (텍스트↔박스 결함 방지)

과거 리뷰들에서 박스가 좁아 텍스트가 흘러나오거나 viewBox 밖으로 잘리는
결함이 반복 발생. 작성 단계에서 다음 4가지를 의식한다.

1. **박스 폭 = 텍스트 폭 + 좌우 8px 패딩**
   - 영문/숫자 1자 ≈ font-size × 0.55, 한글 1자 ≈ font-size × 1.0
   - 예: font-size=11, "PagedAttention 캐시"(영 13자+한 4자) → ~116px → rect width ≥ 132
   - 한 박스에 한글+영문이 섞이고 18자 이상이면 두 줄로 분할 권장

2. **viewBox = 가장 바깥 요소 좌표 + 20px 여유**
   - 모든 좌표가 viewBox 안. 하단 축 라벨은 viewBox height에서 (font-size + 10px) 위로.
   - `overflow="visible"`을 안 적으면 브라우저 기본값(hidden)으로 잘림.

3. **`text-anchor` 항상 명시**
   - middle: x = 박스 중심 (중앙 정렬)
   - end: x = 텍스트 우측 끝 (우측 경계 근처 라벨)
   - start: x = 텍스트 시작점 (기본값 — 안 적으면 적용)
   - 기본값 의존 금지 — 항상 명시.

4. **화살표/선은 텍스트 빈 구간으로**
   - `<line>`·`<path>`의 y가 인접 `<text>` y와 (font-size × 0.7) 이내면 시각 접촉.
   - 박스 사이 빈 공간에 라우팅.

**대안 — SVG 회피**: 도형 ≥ 4개이고 박스당 한글 ≥ 8자(또는 영문 ≥ 20자)면
CSS Flex 박스 + 화살표 이모지(→ ↓ ↘)가 더 안전.
SVG는 "3~5개 박스, 박스당 한글 ≤ 6자 / 영문 ≤ 15자" 규모에서만 권장.

### M-MD

- 섹션 헤더 `##`
- 핵심 수치는 `> blockquote`
- 한계 (a)(b)는 별도 sub-heading

### M-EN

- 프롬프트와 출력 모두 영어
- 섹션 이름: Setup / Method / Findings / Significance / Limitations & Critique
- 나머지 규칙(정확성, 자기검토, 청중)은 동일

### M-SELF (add-on)

"한계와 비판" 섹션 끝에 다음 강화 규칙 추가:

- 약점 3개 미만이면 **다시 읽고 3개 찾을 때까지**. "특별한 약점 없음"은 LLM sycophancy 신호.
- 각 약점마다 저자의 **rebuttal 1줄 예상** → 반박이 약한 약점만 최종 유지.

---

## 복붙용 프롬프트 블록

사용자가 "프롬프트만 줘" 요청 시, 위 모드 중 하나를 `[첨부: PDF 논문]`으로 시작하는 단일 블록으로 압축해 출력. 원본 4종(HTML/MD/EN/SELF) 전체는 `output/20260518-paper-review-prompt-research/prompt_template.md` 참조.

## 출력 후 사용자 확인 체크리스트 (1분)

- [ ] 수치 옆에 "Table X" / "Fig. Y" / "Section 4.2" 인용?
- [ ] 한계 (a)(b) 둘 다, 비판 ≥3개?
- [ ] 1줄 정의 없이 등장한 용어?
- [ ] M-HTML이면 브라우저에서 단일 파일로 열리는가?
- [ ] (M-HTML) SVG 텍스트가 박스/viewBox 밖으로 흘러나오지 않는가?

부족하면 "체크리스트 N번 보완해줘"로 1회 추가 요청.

## 변경 이력

- **v1.1 (2026-05-19)**: M-HTML에 SVG 안전 규칙 4가지 추가(텍스트 폭 추정·viewBox 패딩·`text-anchor` 명시·화살표 라우팅). 20편 리뷰 중 9건의 텍스트↔박스 결함을 검사·수정한 사례에서 도출. 자기 검토에 5번 항목, 사용자 체크리스트에 SVG 한 줄 추가.
- **v1 (2026-05-19)**: `output/20260518-paper-review-prompt-research/prompt_template.md`(v1, 2026-05-18)에서 스킬 형태로 이식. 4모드 분기 명시, 트리거 디스크립션 추가.
