---
name: leejaymin-slides
description: Use this skill when the user wants presentation slides in 이제민(LeeJaymin) 교수 스타일. Trigger on Korean cues (지도교수, 지도교수님 스타일, 이제민 교수, leejaymin, ETRI 템플릿, 학회 oral, 학생 발표, 연구실 세미나, 저널클럽) and English cues (advisor's style, professor Lee, Jemin Lee style, ETRI deck, lab seminar, journal club). Do NOT layer a generic MiniMax/Brandlogy academic design system on top of this skill's rules. **Critical decision tree** — within Format A there are now THREE sub-modes: (A1) text-heavy "personal study" for INTERNAL lab seminars/journal-clubs (5–9 bullet lines per slide); (A2-fig) figure-centric for EXTERNAL conference orals WITHOUT an advisor-provided template (1 large diagram + 1-line headline + ≤2 caption lines per slide, mirroring Tri Dao / Zhihao Jia / Matt Gormley FlashAttention talks); and **(A2-tmpl) advisor-provided template mode** — when advisor or the conference hands you an actual .pptx template, that template's design system (fonts, colors, chapter badges, label strips) IS the advisor's intent and **completely overrides** this skill's anti-checklist. The only A2 rule that still applies in A2-tmpl is content density (1 figure + 1 headline + ≤2 caption lines per slide). Choosing the wrong sub-mode is the most common mistake. Format B (4:3 ETRI internal template) is for in-house ETRI reports. Use IN COMBINATION with the standard pptx skill (PptxGenJS for mechanics) but use ONLY this skill's design rules. Source: 8 public PDFs from leejaymin.github.io + 6 FlashAttention talk references + 1 advisor-provided template (`presentation/IJCAI2026.pptx`, 2026-05-11) analyzed in `references/STYLE.md`.
---

# LeeJaymin Slides

학생·연구원이 이제민(Jemin Lee) 교수 스타일로 발표 슬라이드를 만들 때 사용하는 스킬.
**핵심**: 슬라이드는 도구가 아니라 콘텐츠를 운반하는 그릇이다. 장식이 보이면 콘텐츠가 진다.

## Quick orientation

| 질문 | 위치 |
|---|---|
| 어떤 포맷(A vs B)을 골라야 하나? | §1 아래 |
| 정확한 색·폰트·여백 수치는? | `references/STYLE.md` §2.2~2.3 (A포맷), §3.2 (B포맷) |
| 슬라이드 종류별 와이어프레임은? | `references/EXAMPLES.md` |
| 절대 하면 안 되는 것 (안티패턴)? | `references/STYLE.md` §4 |
| 발표 전 셀프 체크리스트? | §3 아래 + `references/STYLE.md` §5 |
| 어떻게 .pptx 파일을 실제로 생성하나? | `pptx` 스킬과 함께 사용 (PptxGenJS) |

**작업 시작 전 반드시 `references/STYLE.md` 와 `references/EXAMPLES.md` 둘 다 읽는다.**
모든 수치(색 hex, 폰트 사이즈, 여백, 위치)는 거기서 가져와야 한다 — 본문에서 임의로 추론 X.

---

## 1. 포맷 선택 — A1 / A2-fig / A2-tmpl / B

이 결정이 가장 중요하다. **잘못된 sub-mode 선택이 가장 흔한 실수**.

먼저 **양식 파일이 있는지** 확인 — 있으면 A2-tmpl이 우선이다.

```
사용자 입력 / 컨텍스트                                                → 선택
──────────────────────────────────────────────────────────────────────────
.pptx/.key 양식 파일이 있고 advisor·학회·랩이 제공한 것              → A2-tmpl (양식 우선)
"외부 학회 oral" / "IJCAI/ICML/NeurIPS/CVPR/CHI" / "Oral" + 양식 X    → A2-fig (그림 중심)
"논문 발표" + 시스템·HW·효율 논문(FlashAttention 류) + 양식 X         → A2-fig
"논문 발표" + ML 이론·NLP·CV 일반 + 양식 X                            → A2-fig
"저널 클럽" / "랩 미팅" / "내부 논문 리뷰" / "스터디 발표"            → A1 (텍스트 위주)
"ETRI 사내 보고" / "연구실 세미나" 한국어 정식 발표                   → B (4:3 ETRI)
사용자가 명시 없음 + paper.tex/논문 PDF + 양식 X                      → A2-fig
사용자가 명시 없음 + 그 외                                            → A1 (단 외부 발표 여부 + 양식 보유 여부 1회 확인)
```

| 차이 | A1 (Personal Study) | A2-fig (External Oral, no template) | A2-tmpl (Advisor-provided template) | B (ETRI Template) |
|---|---|---|---|---|
| 비율 | 16:9 (13.65×7.68") | 16:9 (13.65×7.68") | **양식이 정한 비율** (예: IJCAI 13.33×7.50) | 4:3 (10.83×7.5") |
| 폰트 | KoPub돋움체 Bold | KoPub돋움체 Bold | **양식 폰트 그대로** (예: Paperlogy 6 SemiBold) | KoPub돋움체 Bold |
| 색 팔레트 | 검정 + 빨강 인라인 | 검정 + 빨강 인라인 | **양식 색 그대로** (양식이 빨강 안 쓰면 빨강도 안 씀) | 검정 + 청록 + 빨강 + 파랑 |
| 챕터 뱃지·라벨 띠 | 없음 | 없음 | **양식이 정한 그대로 keep** | ETRI 로고 + 섹션명 |
| 슬라이드당 텍스트 | 5~9줄 불릿 | 1줄 헤드라인 + 0~2줄 캡션 | **1줄 헤드라인 + 0~2줄 캡션** (콘텐츠 밀도는 A2 동일) | 3~6줄 |
| 슬라이드당 그림 | 0~1개 (있으면 작게) | **1개 큰 도형/차트가 메인** | **1개 큰 도형/차트가 메인** | 1~2개 |
| 적합 청중 | 연구실 내부 | 외부 학회 oral, 양식 무관 | **외부 학회 oral, 양식 받았을 때** | ETRI 사내 |
| 출처 인스피레이션 | advisor의 5개 PDF (efficient-execution, hawqv3, integer-quantization, ml-perf, mosaic) | advisor의 MobileViT 일부 + Tri Dao Stanford + Zhihao Jia CMU + Matt Gormley CMU | **`presentation/IJCAI2026.pptx`** (advisor가 직접 제공, 2026-05-11) | advisor의 Jetson, VTA |

**A2-fig / A2-tmpl 공통 핵심 공식 (절대 잊지 말 것)**:
> **1 슬라이드 = 1 큰 도형 / 차트 / 다이어그램 + 1줄 헤드라인 + 0~2줄 캡션**
> 텍스트 불릿 5줄 이상이 들어가면 그건 A1이지 A2가 아니다.

### A2-tmpl: 양식 우선 원칙 (반드시 숙지)

advisor가 직접 양식을 준 경우, 그 양식의 디자인 시스템(폰트·색·챕터 뱃지·라벨 띠 등)이 곧 advisor 의도다. 본 스킬의 §2 안티체크리스트는 *그 양식 자체에는 적용되지 않는다*.

- 양식이 **Paperlogy** 같은 컨슈머 폰트를 쓰면 → **그대로 사용**, KoPub로 교체 X
- 양식이 좌상단 큰 챕터 번호 "01" 뱃지를 두면 → **그대로 사용**, 제거 X
- 양식이 부제·강조에 파랑(#0673F9) / 다크블루(#173C8B)를 쓰면 → **그대로 사용**, 검정으로 교체 X
- 양식이 슬라이드마다 라벨 띠("Contents" 등)를 두면 → **섹션명으로 채워서 keep**

단, 양식이 안 쓴 장식(그라디언트 KPI 박스, 웨이브 데코, drop shadow 등)을 *내가 추가*하지는 않는다 — 양식 = 디자인 ground truth, 더하지도 빼지도 않는다.

빨강 강조도 양식이 안 쓴다면 안 쓴다 (자연스러움 확인 후 사용자 피드백 받아 추가 가능).

**A2-fig anti-checklist** (양식이 없을 때만 적용; 하나라도 해당하면 A2-fig 위반):
- ❌ 한 슬라이드에 1단 불릿이 4개 이상
- ❌ 슬라이드의 절반 이상이 텍스트
- ❌ 그림이 textbox 옆 보조 자리에 작게 들어감 (그림이 메인이어야 함)
- ❌ 결과 KPI가 차트와 별도로 또 텍스트 불릿으로 반복됨

**A2-tmpl anti-checklist** (양식이 있을 때 적용):
- ❌ 양식이 정한 폰트·색·뱃지를 임의로 교체/제거
- ❌ 양식이 안 쓴 장식(그라디언트, 라운드 박스, KPI 카드 등)을 추가
- ❌ 한 슬라이드에 1단 불릿이 4개 이상 (콘텐츠 밀도는 A2 원칙 그대로)
- ❌ 결과 KPI가 차트와 별도로 또 텍스트 불릿으로 반복됨

---

## 2. 절대 규칙 (A1 / A2-fig / B 적용 — A2-tmpl 예외)

작업 도중 "이건 더 예쁘게 만들 수 있을 것 같은데" 라는 충동이 들면 **멈춘다**.
지도교수님 스타일은 의도적으로 미니멀하다. 다음을 절대 *추가*하지 않는다:

- ❌ 그라디언트, 둥근 모서리 카드, KPI 박스, 컬러 채움 박스
- ❌ 챕터 번호 뱃지 (좌상단 동그라미 안 "01")
- ❌ 웨이브/패턴 장식 띠
- ❌ Drop shadow, 3D 효과
- ❌ Paperlogy / 기타 컨슈머·브랜딩 폰트
- ❌ "Bridging X..." 류 카피라이팅 톤 헤드라인 (논문 제목 그대로 사용)
- ❌ Q1/Q2/Q3 같은 라운드 뱃지, 별표(★)·화살표(▶) 장식 prefix 남용

대신:
- ✅ 흰 배경 (`#FFFFFF`)
- ✅ 검정 굵은 타이포(KoPub돋움체 Bold / 시스템 sans Bold)
- ✅ 본문은 불릿 + 들여쓰기 (박스 X)
- ✅ 강조는 빨강(`#FF0000`) 인라인만 (A포맷)
- ✅ 이미지·차트는 원본 PDF 그대로 임포트 (재포장 X)
- ✅ 인용은 슬라이드 하단 한 줄 `[N] reference` 또는 URL
- ✅ 빈 공간은 그대로 둔다 (강제로 채우지 않음)

### ⚠️ A2-tmpl 예외 (advisor가 양식을 직접 준 경우)

위 안티패턴 목록은 **advisor가 직접 양식을 제공한 경우 그 양식 자체에는 적용되지 않는다**. 양식이 Paperlogy 폰트·챕터 뱃지·라벨 띠·컬러 강조를 사용하면 그건 advisor가 그 디자인을 승인한 것이다.

A2-tmpl에서 적용되는 규칙:
- ✅ 양식이 정한 모든 시각 요소(폰트·색·뱃지·띠·로고)를 **그대로 keep**
- ✅ 양식 안에서 **콘텐츠 밀도만** A2 원칙(1 그림 + 1 헤드라인 + ≤2 캡션) 적용
- ❌ 양식이 안 쓴 장식을 *내가* 추가하지는 않는다 (양식 = 시각 ground truth, 더하지도 빼지도 않음)
- ❌ 양식이 안 쓴 색(예: 빨강)을 *내가* 추가하지 않는다 — 사용자가 "강조가 부족하다" 피드백을 줄 때까지 대기
- ❌ 양식이 정한 폰트를 KoPub 등으로 *교체*하지 않는다

---

## 3. 워크플로

### Step 1 — Sub-mode + 핵심 정보 확정 (코드 작성 전)

확정 순서:
1. **양식 파일 보유 여부 먼저 확인** — `.pptx`/`.key`/`.potx` 등이 작업 디렉토리에 있는가? 사용자가 "advisor/지도교수님이 줬다", "학회에서 받았다", "랩 표준 양식이다" 같은 컨텍스트를 줬는가? 있으면 → **A2-tmpl 확정**, 양식 분석으로 바로 진입.
2. **Sub-mode 결정** (양식 없을 때): A1 / A2-fig / B. §1 결정 트리 참조. 모호하면 사용자에게 1줄 확인 — 단 *반드시* "양식 받은 게 있는지"도 함께 묻는다.
3. **타이틀 슬라이드 정보**: 논문 제목 / 저자 (전체) / 기관·Venue / Presenter / URL / 날짜 / "Study Season #N" 류 라벨
4. **콘텐츠 흐름**: 목차 → 본문 슬라이드 N개 → Summary/Conclusion → (Backup if any)
5. **강조 단어**: 각 본문 슬라이드에서 강조할 핵심 단어/구절. **A2-tmpl이면 양식이 정한 강조색만 사용** (양식이 빨강을 안 썼다면 강조 색 추가 X).
6. **A2-fig / A2-tmpl 추가 항목**: 각 슬라이드의 메인 그림 자산 인벤토리. 부족하면 다음 단계에서 직접 생성한다.

### Step 1a — A2-tmpl 양식 분석 (A2-tmpl 전용, 매우 중요)

양식을 받은 경우 빌드 전에 **양식의 디자인 시스템을 추출**한다. python-pptx로 다음을 측정:

- **캔버스**: `prs.slide_width`, `prs.slide_height` (EMU → in)
- **레이아웃**: `prs.slide_layouts` 이름·placeholders
- **표지 슬라이드 분석**: 제목 위치/폰트/색, 부제 위치/폰트/색, 저자 정보 영역
- **본문 슬라이드 분석**: 챕터 번호 뱃지 위치/색/폰트, 제목 위치/폰트, 라벨 띠 텍스트/위치, 본문 콘텐츠 영역 좌표
- **마스터·테마**: 슬라이드 번호 placeholder, 배경 색
- **양식이 사용하는 모든 색** 목록화 (HEX) — 그 외 새 색 사용 금지의 baseline

추출 결과를 별도 메모(예: `presentation/IJCAI2026_전략.md` §1.1)로 정리하고 그 안에서만 디자인 결정한다.

### Step 1.5 — A2 그림 자산 점검 + 생성 (A2 전용, 매우 중요)

A2는 슬라이드 = 그림이다. 그림이 없으면 만든다. 가능한 도구:
- **이미 있는 PDF/PNG 재사용** — 논문의 figure (architecture, batch_8, sqnr, kernel 등)
- **matplotlib PNG 생성** — 행렬 색칠, 비교 차트, 비유 다이어그램 (스크립트로 일관된 톤 유지)
- **PowerPoint 네이티브 도형** — python-pptx의 `add_shape` + `add_connector`로 박스/화살표 다이어그램
- **수식 PNG** — matplotlib mathtext 또는 LaTeX → 투명 PNG (이미 eq_*.png 패턴 있음)

**원칙**: 사용자에게 "그림을 만들어 달라" 요청하지 말 것. 시스템 논문의 시각화는 LLM이 충분히 만들 수 있다 (예: GPU 메모리 계층 비교 박스, Q/K/V 행렬 색칠, scale explosion 비유).
사용자가 만들어야 할 그림은 **사진·렌더링·인물 일러스트**뿐이며 학술 논문 발표에는 거의 등장하지 않는다.

### Step 2 — 슬라이드 종류 매핑

| 종류 | A1 (텍스트 위주) | A2 (그림 중심) |
|---|---|---|
| (a) 타이틀 | 동일 | 동일 |
| (b) 목차 | 1단 불릿 6~7개 | 1단 불릿 6~7개 (또는 단순 구조 도형) |
| (c) 본문 | 5~9줄 불릿 + 들여쓰기 | **1줄 헤드라인 + 1 큰 그림 + 1줄 캡션** |
| (d) 그림 슬라이드 | 그림은 보조 | (c)와 같음 — A2에서는 모든 본문이 (d) 유형 |
| (e) Summary | 5~9줄 불릿 | 핵심 결과 차트/도형 1개 + 1줄 결론 |

**A2 본문 슬라이드 템플릿**:
```
{1줄 헤드라인, 좌상단, 36~42pt Bold 검정}

[                                                         ]
[                                                         ]
[              메인 그림/차트/도형                          ]
[              슬라이드 폭 70~95% 차지                      ]
[                                                         ]
[                                                         ]

  {0~2줄 캡션, 14~18pt, 회색 또는 검정}     (선택, 핵심만)
{출처/인용, 하단 작은 회색 한 줄}
```

### Step 3 — 빌드 (pptx + 본 스킬 결합)

- 메커니즘: `pptx` 스킬(PptxGenJS) 또는 python-pptx
- 디자인: 본 스킬의 `references/STYLE.md` 수치 그대로 적용
- 절대 MiniMax/Brandlogy류 일반 학술 발표 디자인 시스템을 섞지 않는다

### Step 4 — 셀프 체크리스트 (저장 전 필수)

**공통 체크 (A1 / A2-fig / B 적용 — A2-tmpl은 §1.1 디자인 층 참조)**:
- [ ] 모든 슬라이드 배경 = 순백색
- [ ] 챕터 뱃지·KPI 카드·웨이브 데코·라운드 박스 등 장식 0
- [ ] 제목 = 좌상단 검정 Bold (B포맷이면 짙은 청록)
- [ ] 강조색 = 빨강(또는 파랑) 인라인만, 절제됨
- [ ] 인용/링크 = 슬라이드 하단 한 줄
- [ ] 발표자 정보(Presenter / URL / 날짜) = 타이틀 슬라이드에 포함
- [ ] 빈 공간 강제로 채우지 않음

**A2-fig 추가 체크 (외부 학회 oral, 양식 없음)**:
- [ ] 각 본문 슬라이드에 **메인 그림 1개**가 화면 중앙·하단 영역의 50% 이상 차지
- [ ] 본문 텍스트 ≤ 헤드라인 1줄 + 캡션 2줄 (총 3줄 이하)
- [ ] 1단 불릿이 4개 이상인 슬라이드 = 0개 (있으면 그림으로 변환)
- [ ] 그림 옆 텍스트 박스가 그림보다 크지 않음
- [ ] 결과 슬라이드: KPI를 차트로 보여주고 차트 안 라벨/주석으로 강조 (텍스트 불릿으로 또 반복하지 않음)

**A2-tmpl 체크 (advisor/학회가 양식을 직접 줌; 두 묶음 모두 통과해야 함)**:

*디자인 층 — 양식 보존 (안티체크리스트가 아닌 양식 준수)*
- [ ] 캔버스 = 양식 비율 그대로
- [ ] 모든 텍스트 폰트 = 양식 폰트 (예: Paperlogy 6 SemiBold)
- [ ] 표지 부제 색·저자 정보 위치 = 양식 그대로
- [ ] 본문 챕터 번호 뱃지·라벨 띠 = 양식 그대로 (값만 채움)
- [ ] 슬라이드 번호 placeholder 동작
- [ ] **양식이 안 쓴 색·폰트·장식 추가 0** (그라디언트, 빨강, 추가 폰트 등)

*콘텐츠 층 — A2 톤*
- [ ] 본문 슬라이드당 1 헤드라인 + 큰 그림(50%↑) + 캡션 ≤2줄
- [ ] 1단 불릿 4개↑ 슬라이드 = 0
- [ ] 그림이 텍스트 박스보다 크다
- [ ] 헤드라인 = 논문 표현 그대로 (마케팅 카피 톤 X)
- [ ] 결과 슬라이드: KPI는 차트 안 라벨로, 텍스트 불릿으로 반복 X
- [ ] 빈 공간 강제로 채우지 않음

**A1 추가 체크 (내부 스터디용)**:
- [ ] 본문 = 불릿 + 들여쓰기 중심 (박스 감싸기 X)
- [ ] 슬라이드당 본문 텍스트 5~9줄 (너무 적어도, 너무 많아도 X)

추가 검증: LibreOffice로 PDF 렌더 → 슬라이드 1·중간·마지막 PNG로 시각 확인.

---

## 4. 의심 시 행동

- **"이거 너무 휑한 것 같은데?"** → 그게 정상. 빈 공간을 두는 것이 이 스타일의 핵심.
- **"본문이 5줄밖에 안 되는데 더 넣을까?"** → 넣지 않는다. 결론 한 줄로 끝낼 수 있으면 한 줄로 끝낸다.
- **"색을 더 써도 되지 않을까?"** → 안 된다. A1/A2-fig는 검정·빨강만, B는 검정·청록·빨강·파랑만, **A2-tmpl은 양식이 쓴 색만**.
- **"양식의 챕터 뱃지가 안티패턴 아닌가?"** → A2-tmpl이면 *아니다*. advisor가 그 양식을 줬다 = 그 디자인 OK. A1/A2-fig일 때만 안티패턴.
- **"양식의 폰트가 Paperlogy인데 KoPub로 바꿀까?"** → A2-tmpl이면 *바꾸지 않는다*. 양식 폰트가 advisor의 선택.
- **"논문 제목이 너무 길어 보이는데 줄여서 광고 카피처럼 만들까?"** → 만들지 않는다. 논문 제목 그대로 사용.

---

## 5. 출처 검증 한계 (꼭 사용자에게 알린다)

본 스킬의 패턴 출처는 두 갈래다 — 충돌 시 **advisor 직접 제공 자료가 우선**:

1. **공개 8개 슬라이드** (`output/20260511-leejaymin-slides/pdfs/`) — A1/A2-fig/B 패턴의 출처. advisor가 *과거에 사용*한 personal study/ETRI 톤. 지도교수님과 직접 합의한 가이드가 아님.
2. **advisor가 직접 제공한 양식 파일** — 예: `presentation/IJCAI2026.pptx` (2026-05-11 받음). **A2-tmpl의 ground truth.** 1번과 충돌하면 *이쪽이 옳다* — 1번은 일반화의 한계가 있다.

원칙:
- A2-tmpl 양식이 1번의 안티패턴(Paperlogy, 챕터 뱃지 등)을 포함하면 → 1번을 양식에 맞추는 방향으로 재해석. 양식의 디자인은 그대로 따른다.
- 학회마다 권장 비율·폰트 임베딩 정책이 다르면 학회 가이드 우선.
- 첫 적용 시(특히 A1/A2-fig) 1회 점검을 받기를 권한다.
