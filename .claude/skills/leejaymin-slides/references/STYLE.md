# LeeJaymin 발표 슬라이드 스타일 가이드

> 출처는 두 갈래다. 충돌 시 advisor가 직접 제공한 양식이 우선:
>
> 1. **공개된 advisor 발표 자료 8개 PDF** (`output/20260511-leejaymin-slides/pdfs/`) — A1/A2-fig/B의 출처. 일반 패턴 추출이지만 **각 sub-mode 한계**가 있다.
> 2. **advisor가 직접 제공한 양식** (`presentation/IJCAI2026.pptx`, 2026-05-11) — A2-tmpl의 ground truth. 1번이 정의한 안티패턴이라도 이 양식 안에 있으면 advisor가 승인한 것이다.

---

## 0. 출처

| # | 파일 | 슬라이드 | 종류 |
|---|---|---|---|
| 1 | `efficient-execution-of-quantized-deep-learning-models-a-compiler-approach.pdf` | 31 | 논문 발표 (개인 스터디) |
| 2 | `hawqv3-dyadic-neural-network-quantization.pdf` | 17 | 논문 발표 (개인 스터디) |
| 3 | `integer-quantization-for-deep-learning-inference-principles-and-empirical-evaluation.pdf` | 29 | 논문 발표 (개인 스터디) |
| 4 | `ml-perf-an-industry-standard-benchmark-suite-for-machine-learning-performance.pdf` | 23 | 논문 발표 (개인 스터디) |
| 5 | `pact19-mosaic-...slicing-and-execution-...-inference.pdf` | 23 | 논문 발표 (개인 스터디) |
| 6 | `mobilevitv1.pdf` | 27 | 논문 발표 (ETRI 템플릿) |
| 7 | `jetson-agx-xavier-and-nvdla-introduction-and-usage.pdf` | 40 | 기술 소개 (ETRI 템플릿) |
| 8 | `versatile-tensor-accelerator-vta-introduction-and-usage.pdf` | 51 | 기술 소개 (ETRI 템플릿) |

세 가지 sub-mode가 있다 (A는 다시 셋으로 분리):

- **A1. 미니멀 개인 스터디 포맷** (출처 1–5번): 16:9, 장식 0, 흰 배경, 검은 굵은 제목 + 빨강 강조 — *내부 스터디용*
- **A2-fig. 그림 중심 외부 oral** (출처 #6 MobileViT 일부 + 외부 영감 5개): A1과 같은 디자인 + 콘텐츠는 그림 중심 — *외부 학회 oral, 양식 없을 때*
- **A2-tmpl. 양식 우선 외부 oral** (출처: `presentation/IJCAI2026.pptx`): **양식의 디자인 시스템이 ground truth** (Paperlogy 폰트, 챕터 뱃지, 컬러 강조 모두 keep) + 콘텐츠는 그림 중심 — *외부 학회 oral, 양식을 advisor/학회로부터 받았을 때*
- **B. ETRI 사내 템플릿** (출처 7–8번): 4:3, 우상단 ETRI 로고, 섹션명/제목 2단, 청록 강조 — *사내·연구실 정식 보고*

외부 학회 발표 시: **양식 받은 것이 있으면 무조건 A2-tmpl이 우선이다**. 양식이 없을 때만 A2-fig.

---

## 1. 핵심 원칙 (두 포맷 공통)

1. **장식 0** — 그라디언트, 라운드 카드, KPI 박스, 컬러 채움 박스 등 일체 사용하지 않음
2. **타이포 3원소만으로 정보 전달** — 제목 / 본문 / 강조색
3. **본문 = 불릿 + 들여쓰기** — 카드/박스 분할 X, indent 계층(2~3단)으로 정보 그룹화
4. **강조는 색 1~2개만** — 빨강(주의/de-emphasis 모두), 파랑(positive/링크)
5. **이미지·차트는 원본 그대로 임포트** — 재포장하지 않음. 캡션도 별도 박스로 감싸지 않고 인라인 작은 글씨
6. **인용은 슬라이드 하단** — `[N] reference text` 또는 `https://...` 한 줄
7. **모든 텍스트는 직접 가독** — 발표자 노트로 떠넘기지 않고 슬라이드에 결론을 쓴다

---

## 2. 포맷 A — 미니멀 개인 스터디 (권장: IJCAI Oral)

### 2.1 캔버스
- **비율**: 16:9 (13.65" × 7.68")
- **배경**: 순백색 `#FFFFFF`, 마스터 장식 없음
- **여백**: 좌우 약 0.6~0.8" (페이지 폭의 5%), 상하 0.4~0.6"

### 2.2 색 팔레트
| 용도 | 색 | 비고 |
|---|---|---|
| 본문/제목 | `#000000` 검정 | 굵게(Bold) 사용 빈도 높음 |
| 강조 (positive·결론) | `#FF0000` 빨강 | "Lack of study", "Review", 핵심 발견 단어만 인라인 강조 |
| 보조 강조 (가끔) | `#0070C0` 파랑 | 거의 안 씀 (B 포맷에서 더 활발) |
| 점선 구분선 | `#808080` 회색 점선 | 타이틀과 본문 구분 시 |

### 2.3 폰트
- 영문: `KoPub돋움체 Bold` 또는 시스템 sans (Mac: `AppleSDGothicNeo`, Windows: `맑은 고딕`)
- **굵은 검정이 거의 모든 텍스트의 기본** — 일반 weight는 인용·날짜·발표자 라인에서만
- 사이즈 가이드 (16:9 13.65" 폭 기준):
  - 제목 슬라이드 메인 타이틀: **48~60pt**, Bold
  - 일반 슬라이드 제목: **40~44pt**, Bold
  - 본문 1단계 불릿: **24~28pt**, Bold
  - 본문 2단계 불릿: **20~22pt**, Bold (살짝 작게)
  - 인용·캡션: **12~14pt**, Regular

### 2.4 슬라이드 종류 5가지

#### (a) 타이틀 슬라이드
```
                                                                      
                                                                      
                                                                      
   {논문 제목, 큰 굵은 검정, 가운데 정렬, 2~3줄 가능}
   - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - 
                          {기관, Venue (e.g. "Amazon Web Services / Arxiv 2020")}
                                                                      
                                                                      
                          Presenter: {Jemin Lee}
                          https://leejaymin.github.io/index.html
                          {YYYY. MM. DD}
                          {Study Season #N}  ← 작은 굵은 검정, 우하단/중앙
```

#### (b) Contents 슬라이드 (목차)
- 제목 "Contents" 좌상단
- 1단 불릿만, 큼지막한 사이즈, 검정 굵게
- 줄간 여백 넉넉히 (1.6~1.8)

#### (c) 일반 본문 슬라이드
```
{슬라이드 제목, 좌상단, 40~44pt Bold 검정}

• {1단 불릿, 24~28pt Bold 검정}
   {핵심 단어 빨강 강조 인라인 가능}
   • {2단 불릿, 20~22pt Bold 검정}
   • {2단 불릿}

• {1단 불릿}
   ...
```
- 빈 영역(하단)을 그대로 비워둔다 — 강제로 채우지 않음
- 슬라이드당 1단 불릿 2~4개, 2단 불릿 0~3개

#### (d) 그림·다이어그램 슬라이드
```
{슬라이드 제목, 좌상단}

[원본 PDF 그림을 거의 그대로 임포트, 슬라이드 폭의 80~95% 차지]

(이미지 안에 화살표/하이라이트 박스를 직접 그려둠 — 슬라이드 위 텍스트 박스로 추가 X)
```
- 캡션은 이미지 우/하단에 작은 검정 글씨로 한 줄
- 인용이 있으면 슬라이드 하단에 `[N] paper, year` 형식 한 줄

#### (e) Summary / Conclusion 슬라이드
- (c)와 동일 구조
- 본문 1단 불릿이 더 길고 결론적인 문장
- 2단 불릿으로 후속 디테일

### 2.5 챔피언 예시 (정확히 이대로)

**HAWQ-V3 슬라이드 1 (타이틀)**:
```
                                                                  
       HAWQ-V3: Dyadic Neural Network                            
                  Quantization                                    
─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─
   Zhewei Yao, Zhen Dong, Zhangcheng Zheng, Amir Gholami, ...     
              Qijing Huang, Yida Wang, ..., Kurt Keutzer          
                                                                  
                       UC Berkeley, ICML 2021                     
                                                                  
                       Presenter: Jemin Lee                       
                  https://leejaymin.github.io/index.html          
                            14 Oct. 2021                          
                       DL Compiler Study Season #1                
```

**Efficient Execution 슬라이드 2 (Introduction)**:
```
Introduction

• TensorFlow, TFLite, MXNet, and PyTorch provides ability to
  quantize models with a [small drop in accuracy.]   ← 빨강

• [Lack of study] to execute quantized models on a variety of   ← 빨강
  hardware platforms.

• TFLite has highly optimized kernels for quantization on ARM.
   • (X) Intel CPUs and Nvidia GPUs.
```

---

## 3. 포맷 B — ETRI 사내 템플릿 (참고)

### 3.1 캔버스
- **비율**: 4:3 (10.83" × 7.5")
- **상단 헤더**: 우상단 ETRI 로고, 좌상단 섹션명(회색 작은 글씨) + 슬라이드 제목(짙은 청록 `#0E4D5C`)
- **하단 푸터**: 가로 룰 + 우측 페이지 번호 `| N |`

### 3.2 색 팔레트
| 용도 | 색 |
|---|---|
| 슬라이드 제목 | `#0E4D5C` (짙은 청록) Bold |
| 섹션명(상단) | `#A0A0A0` (회색 30%) |
| 본문 | `#000000` 검정 (sub-bullet은 회색 70%로 살짝 약화) |
| 강조 positive | `#0070C0` 파랑 인라인 |
| 강조 negative | `#FF0000` 빨강 인라인 |
| 헤더 배경 | `#F5F0F5` 연보라 (옅게) |

### 3.3 타이틀 슬라이드
- 상단 1/3에 ETRI 로고
- 중간에 짙은 청록 가로 띠, 흰 글씨 큰 굵은 제목 (영문+한글 혼용 가능)
- 띠 아래 발표자/날짜 좌측 정렬 작게

### 3.4 목차 슬라이드 (B 포맷 특징)
```
[ETRI 로고]
                                          
                                          
        목     ┌──────────────────┐       
        차    │ 1   NPU 시작의 배경 │  ← 진한 청록 박스, 현재 챕터 강조
              ├──────────────────┤       
              │ 2   VTA 구조 및 성능 │  ← 회색 박스 (다음 챕터)
              ├──────────────────┤       
              │ 3   코드 분석 ...   │       
              ├──────────────────┤       
              │ 4   향후 계획       │       
              └──────────────────┘       
                                  | 2 |
```

### 3.5 본문 슬라이드 헤더
```
{섹션명, 회색 작은 글씨}                                      [ETRI 로고]
{슬라이드 제목, 짙은 청록 Bold 큰 글씨}
─────────────────────────────────────────────────────────────
{본문…}

─────────────────────────────────────────────────────────────
[1] reference                                               | N |
```

---

## 2.6 Sub-mode A2 — 그림 중심 외부 학회 Oral

A2는 A1과 캔버스·색·폰트 모두 동일하지만 **콘텐츠 밀도와 구성**이 다르다.
이 모드는 **반드시 외부 학회 oral 발표(IJCAI/ICML/NeurIPS/CVPR/CHI 등)** 에 사용한다.

### 2.6.1 출처 인스피레이션
- advisor MobileViT (slide 6 "Recap ViT": 큰 트랜스포머 도형 + 코드 캡처)
- Tri Dao Stanford 2025 (`[TriDao]_flashattention_stanford_llmsys_2025.pdf`)
- Zhihao Jia CMU 15-779 (`[ZhihaoJia]_cmu_15779_transformers_flashattention.pdf`)
- Matt Gormley CMU 10-423 (`[MattGormley]_cmu_10423_s25_efficient_attention.pdf`)
- Aran Nayebi CMU 10-423 (`[AranNayebi]_cmu_10423_efficient_attention.pdf`)

### 2.6.2 핵심 공식

> **1 슬라이드 = 1 큰 도형/차트/다이어그램 + 1줄 헤드라인 + 0~2줄 캡션**

### 2.6.3 슬라이드 종류 — A2

#### (a) 타이틀 슬라이드
A1과 동일. 변경 없음.

#### (b) Contents 목차 슬라이드
A1과 동일. 그림 없음 — 텍스트 불릿만으로도 깔끔.

#### (c) 본문 슬라이드 (A2의 메인 패턴)
```
{1줄 헤드라인, 좌상단, 36~42pt Bold 검정}                                  

  [                                                              ]
  [                                                              ]
  [                                                              ]
  [           메인 그림/도형/차트                                  ]
  [           슬라이드 폭 70~95% 차지                              ]
  [           세로로도 슬라이드 높이의 50~70% 차지                  ]
  [                                                              ]
  [                                                              ]
  [                                                              ]

  {0~2줄 캡션 또는 핵심 인사이트 한 줄, 14~18pt}                    

{출처/인용, 하단 작은 회색 한 줄, 12pt}
```

**캡션 톤**:
- "Increasing context length slows down (or stops) training" (Tri Dao 슬라이드 3)
- "Attention scales quadratically in sequence length N" (Tri Dao 슬라이드 5)
- "How to efficiently scale models to longer sequences?" (질문형 캡션도 OK)

**결과 슬라이드 (KPI/차트)**:
- KPI 숫자는 차트 안에 화살표·라벨로 표시 (예: Tri Dao Stanford slide 3의 "2x↓" 빨강 화살표)
- 차트 옆에 KPI를 텍스트 불릿으로 또 반복하지 않는다

#### (d) 풀-그림 슬라이드 (그림이 너무 크면)
```
{선택적 헤드라인, 작게}

[                                                              ]
[              그림 / 다이어그램이 슬라이드 거의 전체              ]
[                                                              ]
{출처, 하단 회색}
```

#### (e) Summary / Conclusion
- 핵심 결과 차트/도형 1개 + 1줄 결론
- "Take-home message" 형태로 압축
- 텍스트 불릿이 더 적절하면 A1 (e) 사용 가능

### 2.6.4 그림 자산 만드는 도구

A2는 그림이 메인이므로, 도구 선택이 중요하다:

| 그림 종류 | 권장 도구 | 예시 |
|---|---|---|
| 행렬 시각화 (Q/K/V 색칠 박스) | matplotlib `imshow` + 색 패치 | Zhihao Jia 슬라이드 4·6 |
| 메모리 계층 비교 (SRAM/HBM 박스) | python-pptx `add_shape` (직사각형 + 텍스트) | Tri Dao Stanford 슬라이드 8 |
| Throughput/Latency 차트 | matplotlib bar/line, 강조 화살표 직접 추가 | Tri Dao Stanford 슬라이드 3 |
| Tile-based attention 흐름도 | python-pptx 박스+화살표 | (논문 figure 1 재구성) |
| 수식 | matplotlib mathtext → 투명 PNG, 또는 LaTeX → PDF → PNG | 이미 eq_*.png 패턴 |
| Flow / 아키텍처 | TikZ → PDF → PNG (정교), 또는 Mermaid → PNG (빠름) | 논문 architecture.pdf |
| 비유 다이어그램 (예: scale explosion 시각화) | matplotlib bar chart with growing bars | (직접 만듦) |

### 2.6.5 A2-fig 안티-체크리스트 (양식이 없을 때만; 하나라도 해당하면 위반)

- ❌ 한 슬라이드에 1단 불릿이 4개 이상
- ❌ 슬라이드 면적의 50% 이상이 텍스트
- ❌ 그림이 textbox 옆 보조 자리에 작게 들어감 (그림이 메인이어야 함)
- ❌ 결과 KPI가 차트와 별도로 또 텍스트 불릿으로 반복됨
- ❌ Background 슬라이드를 텍스트 불릿만으로 채움 (반드시 도형/차트 1개)
- ❌ Method 슬라이드를 step-by-step 텍스트 설명만으로 채움 (반드시 다이어그램 1개)

---

## 2.7 Sub-mode A2-tmpl — advisor가 양식을 직접 준 경우 (외부 학회 oral)

A2-tmpl은 콘텐츠 밀도(1 그림 + 1 헤드라인 + ≤2 캡션)는 A2-fig와 동일하지만 **디자인의 모든 결정을 양식이 정한다**. 본 스킬의 §1·§2.2·§2.3·§4 수치들은 양식과 충돌하면 *적용하지 않는다*.

### 2.7.1 핵심 원칙

> **양식 = 디자인 ground truth**. 양식이 정한 비율·폰트·색·뱃지·라벨 띠를 그대로 keep하고, 양식이 안 쓴 시각 요소는 *내가도* 추가하지 않는다.

### 2.7.2 출처 — `presentation/IJCAI2026.pptx` (advisor 제공, 2026-05-11)

이 양식 분석 결과 (양식이 정한 사양):

| 항목 | 양식이 정한 값 |
|---|---|
| 캔버스 | **13.33 × 7.50 in** (16:9) |
| 폰트 | **Paperlogy 6 SemiBold** (모든 텍스트) |
| 표지 메인 타이틀 | 39pt Bold |
| 표지 부제 | 25pt Bold, **#0673F9 (파랑)** |
| 본문 챕터 번호 | 좌상단 **#173C8B (다크블루) "01" 34pt Bold** |
| 본문 제목 | 챕터 번호 옆 32pt Bold |
| 본문 라벨 띠 | 슬라이드 상단 1줄 (예: "Contents") |
| 슬라이드 번호 | placeholder (마스터) |
| 배경 | 흰색 |

> 이 사양은 advisor가 제공한 양식 파일에서 python-pptx로 직접 추출한 값이다. A2-tmpl 적용 시 이 표가 §2.2~§2.3을 대체한다.

### 2.7.3 슬라이드 종류 — A2-tmpl

#### (a) 타이틀 슬라이드
양식의 `1_제목 슬라이드` 레이아웃 그대로 사용. 텍스트 셀의 내용만 갱신 (메인 타이틀, 부제, 저자/소속/Venue/Presenter/URL/날짜).

#### (b) Contents 목차 슬라이드
양식의 `Title and body` 레이아웃 사용 — 좌상단 챕터 번호 "01" 그대로, 제목 "Contents", 라벨 띠 비워두거나 보충 텍스트. 본문 영역은 1단 불릿 6~7개.

#### (c) 본문 슬라이드 (A2-tmpl 메인 패턴)
```
[01]  {슬라이드 제목, 32pt 양식 폰트}                          [페이지 N]
─────────────────────────────────────────────────────────────
{라벨 띠 1줄, 양식이 정한 작은 글씨}                              
                                                              
  [                                                          ]
  [          메인 그림/도형/차트                              ]
  [          본문 콘텐츠 영역의 70~85% 차지                   ]
  [                                                          ]
                                                              
  {0~2줄 캡션, 양식 폰트, 양식 본문 사이즈}                       
                                                              
{출처/인용, 하단 작은 회색 한 줄}                                  
```
챕터 번호는 섹션이 바뀔 때만 증가 (Intro=01, Background=02, ...). 슬라이드마다 매번 증가시키지 않음 — 양식이 큰 뱃지로 표현한 의도는 챕터 표지로 추정됨.

#### (d) 풀-그림 슬라이드
양식의 본문 콘텐츠 영역을 거의 100% 그림으로 채움. 캡션 1줄만.

#### (e) Summary / Conclusion
본문 패턴(c)과 같음. 결과 차트나 KPI 다이어그램 1개.

### 2.7.4 A2-tmpl 안티-체크리스트

*양식 디자인 보존 (위반 시 advisor 의도 거스름)*:
- ❌ 양식이 정한 폰트를 다른 폰트로 교체 (예: Paperlogy → KoPub)
- ❌ 양식의 챕터 번호 뱃지를 제거하거나 위치 변경
- ❌ 양식이 정한 색을 다른 색으로 교체 (예: #0673F9 → 검정)
- ❌ 양식의 라벨 띠 제거
- ❌ 캔버스 비율 변경

*추가 장식 (위반 시 advisor 안티패턴 추가)*:
- ❌ 양식이 안 쓴 색을 도입 (예: 양식에 빨강이 없는데 빨강 강조 추가)
- ❌ 양식이 안 쓴 장식(그라디언트, drop shadow, 라운드 박스 등) 추가
- ❌ 양식이 안 쓴 폰트(KoPub 등) 혼용

*콘텐츠 밀도 (A2 원칙 그대로)*:
- ❌ 한 슬라이드에 1단 불릿 4개 이상
- ❌ 슬라이드 면적 절반 이상이 텍스트
- ❌ 그림이 textbox 옆 보조 자리에 작게 들어감
- ❌ 결과 KPI가 차트와 별도로 또 텍스트 불릿으로 반복됨

### 2.7.5 다른 양식으로 확장하기

`IJCAI2026.pptx` 외의 양식을 받으면 본 절을 양식별 sub-섹션으로 추가한다:

- **양식 분석 절차**: python-pptx로 캔버스·레이아웃·placeholders·모든 색·폰트 추출
- **분석 결과를 §2.7.2 같은 표로 정리**
- **분석 표가 끝나면 그 양식의 디자인 = 새 ground truth**. 본 스킬의 다른 절은 양식과 충돌하면 우선순위가 낮음

---

## 4. 안티패턴 (A1 / A2-fig / B에서 절대 등장하지 않음)

> **⚠️ 중요**: 본 목록은 A1 / A2-fig / B 모드에서만 적용된다. **A2-tmpl(advisor가 양식을 직접 준 경우)는 양식이 정한 디자인이 ground truth**이므로, 양식 안에 아래 항목이 들어 있어도 advisor가 승인한 것으로 간주한다 (예: `IJCAI2026.pptx`는 Paperlogy 폰트 + 챕터 뱃지 + 컬러 강조를 모두 사용).

A2-tmpl에서도 *양식이 안 쓴* 아래 항목을 *내가 추가*하지는 않는다 — 양식 = 디자인 ground truth, 더하지도 빼지도 않음.

- 그라디언트 배경
- 둥근 모서리 카드/박스에 텍스트를 가둠
- KPI 스트립 (큰 숫자 카드 3개 나란히)
- 컬러 풀 채움 박스 위에 흰 글씨
- 챕터 번호 뱃지 (예: 좌상단 동그라미 안 "01") — A2-tmpl에서는 양식이 두면 keep
- 웨이브/패턴 장식 띠
- 아이콘 (★, ▶, → 등) — 강조 prefix로 가끔 쓰는 것 외에는 없음
- Drop shadow, 3D 효과
- "Bridging Quantization..." 류의 카피라이팅 톤 헤드라인 (논문 제목 그대로 사용) — sub-mode 무관 적용
- Paperlogy / 컨슈머 폰트 — A2-tmpl에서는 양식 폰트가 곧 advisor 선택
- 마케팅용 그래픽

---

## 5. 체크리스트 — 발표 전 셀프 리뷰

### 5.1 A1 / A2-fig / B 공통 체크
- [ ] 모든 슬라이드의 배경이 순백색인가?
- [ ] 챕터 뱃지·KPI 카드·웨이브 데코·라운드 박스 등 장식 요소가 없는가?
- [ ] 제목은 좌상단 검정 Bold (또는 B 포맷이면 짙은 청록)?
- [ ] 본문이 불릿 텍스트 중심인가? (박스로 감싸지 않았는가)
- [ ] 강조색이 빨강(또는 파랑) 인라인 정도로 절제됐는가?
- [ ] 이미지/차트는 원본 PDF 그대로인가? (재가공 X)
- [ ] 인용/링크가 슬라이드 하단 한 줄로 표기됐는가?
- [ ] 발표자 정보(Presenter / URL / 날짜)가 타이틀 슬라이드에 있는가?
- [ ] 슬라이드당 본문 텍스트가 A1=5~9줄, A2-fig=헤드라인+캡션 ≤3줄?
- [ ] 빈 공간을 억지로 채우지 않고 그대로 두었는가?

### 5.2 A2-tmpl 체크 (양식 받았을 때)
- [ ] 양식이 정한 캔버스 비율 그대로?
- [ ] 모든 텍스트 폰트 = 양식 폰트?
- [ ] 양식의 챕터 뱃지·라벨 띠·슬라이드 번호 placeholder가 살아있는가?
- [ ] 양식이 정한 색 외 새 색 도입 0?
- [ ] 양식이 안 쓴 장식(그라디언트·drop shadow·라운드 박스) 추가 0?
- [ ] 본문 슬라이드당 1 그림(콘텐츠 영역 50%↑) + 1 헤드라인 + 캡션 ≤2줄?
- [ ] 1단 불릿 4개↑ 슬라이드 0개?
- [ ] 결과 슬라이드: KPI 텍스트 불릿으로 반복 X?

---

## 6. 적용 시 주의

- 본 가이드의 **§1·§2.1~§2.5·§2.6·§3·§4** 는 *공개된 8개 슬라이드에서 추출한 패턴*이다 — 지도교수님과 직접 합의한 가이드가 아니다.
- 본 가이드의 **§2.7 (A2-tmpl)** 은 *advisor가 직접 제공한 양식*에서 추출했으므로 ground truth로 취급한다.
- A1/A2-fig/B 첫 적용 시 1회 점검 권장.
- A2-tmpl은 양식이 정한 디자인을 그대로 따르면 advisor 의도에 부합 — 별도 점검 부담 적음.
- 학회마다 권장 비율(16:9 vs 4:3), 폰트 임베딩 정책이 다르므로 학회 가이드 우선 적용.
- 본 문서는 외부 학회 oral 발표 비중이 높으므로 **양식 보유 여부를 먼저 묻는 것**이 가장 중요하다.
