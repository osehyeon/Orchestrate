# LeeJaymin Slides — Examples

A1 (텍스트 위주) 와이어프레임 + A2 (그림 중심) 와이어프레임 + 안티패턴 비교.
모든 좌표는 16:9 (13.65" × 7.68") 기준 — Format A. Format B는 STYLE.md §3 참조.

**Sub-mode 결정**:
- 외부 학회 oral (IJCAI/ICML/NeurIPS/CVPR) → **A2 사용 (§A2 와이어프레임)**
- 내부 스터디·랩 미팅·저널클럽 → **A1 사용 (§A1 와이어프레임)**

---

# §A1 — 텍스트 위주 (내부 스터디용)

---

## (a) 타이틀 슬라이드

```
┌──────────────────────────────────────────────────────────────────┐
│                                                                  │
│                                                                  │
│                                                                  │
│       Efficient Execution of Quantized Deep                      │  ← 48~60pt Bold 검정
│           Learning Models: A Compiler Approach                   │     중앙 정렬, 1~3줄
│   ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─       │  ← 회색 점선 구분
│                       Amazon Web Services                        │  ← 22~26pt Regular
│                       Arxiv, 18 Jun 2020                         │
│                                                                  │
│                       Presenter: Jemin Lee                       │
│                  https://leejaymin.github.io/index.html          │
│                          25 Mar. 2021                            │
│                  DL Compiler Study Season #1                     │  ← 16~18pt Bold
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

**규칙**:
- 논문 제목 그대로 사용 (광고 카피로 바꾸지 말 것)
- 점선 구분 위 = 논문 메타, 아래 = 발표자 메타
- 모든 텍스트 가운데 정렬, 검정만 사용 (강조색 X)

---

## (b) Contents 슬라이드 (목차)

```
┌──────────────────────────────────────────────────────────────────┐
│  Contents                                                        │  ← 40~44pt Bold 좌상단
│                                                                  │
│  • Introduction and Background                                   │  ← 28~32pt Bold
│                                                                  │     줄간 1.6~1.8
│  • Quantization Fundamentals                                     │
│                                                                  │
│  • Post-Training Quantization                                    │
│                                                                  │
│  • Techniques to Recover Accuracy                                │
│                                                                  │
│  • Recommended Workflow                                          │
│                                                                  │
│  • Conclusion                                                    │
│                                                  Study Season #2 │  ← 우하단 작은 라벨
└──────────────────────────────────────────────────────────────────┘
```

**규칙**:
- 1단 불릿만, 2단 X
- 굵게(Bold), 검정만
- 챕터 번호 뱃지(원·사각형) 절대 X — 일반 불릿 점만 사용

---

## (c) 일반 본문 슬라이드

```
┌──────────────────────────────────────────────────────────────────┐
│  Diverse Hardware Platforms:                                     │  ← 40pt Bold 좌상단
│                                                                  │
│  • the hardware platforms have varying levels of support for     │  ← 24~28pt Bold
│    quantization.                                                 │     검정 본문
│      • Intel CPU (x86): prefer input data types of the           │  ← 20~22pt Bold
│        quantized conv2d to be uint8 x int8 due to VNNI.          │     2단 들여쓰기
│      • ARMv8: int16 MAC                                          │
│      • ARMV8.2: DOT instruction to directly speed up int8 MAC.   │
│                                                                  │
│                                                                  │
│  (남는 공간은 그대로 둔다 — 강제로 채우지 않음)                       │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

**강조 인라인 예 (빨강)**:
```
  • TensorFlow, TFLite, MXNet, and PyTorch provides ability to
    quantize models with a [small drop in accuracy.]               ← 빨강 인라인

  • [Lack of study] to execute quantized models on a variety of    ← 빨강 인라인
    hardware platforms.

  • TFLite has highly optimized kernels for quantization on ARM.
      • [(X) Intel CPUs and Nvidia GPUs.]                          ← 회색·약간 작게
```

**규칙**:
- 1단 불릿 2~4개, 2단 불릿 0~3개
- 결론·핵심 단어만 빨강 인라인 강조 (한 슬라이드에 1~2개)
- 카드 박스로 감싸지 않는다

---

## (d) 그림·다이어그램 슬라이드

```
┌──────────────────────────────────────────────────────────────────┐
│  Fake Quantization                                               │  ← 40pt Bold
│                                                                  │
│  • Existing quantization algorithms cast quantized weights/      │  ← 짧은 설명 1~2줄
│    activations to FP32 and perform floating point arithmetic     │
│    for inference.                                                │
│  • Our goal is to perform the entire inference using integer     │
│    arithmetic                                                    │
│                                                                  │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │                                                            │  │
│  │   [원본 PDF 다이어그램, 슬라이드 폭의 80~95% 그대로 임포트]    │  │
│  │   (이미지 안에 화살표·라벨이 이미 포함)                        │  │
│  │                                                            │  │
│  └────────────────────────────────────────────────────────────┘  │
│                                                                  │
│  https://en.wikipedia.org/wiki/File:Dyadic_rational.svg          │  ← 우하단 출처 한 줄
└──────────────────────────────────────────────────────────────────┘
```

**규칙**:
- 이미지를 둥근 모서리·그림자·테두리 박스로 감싸지 않는다 (직사각형 그대로)
- 캡션은 인라인 작은 검정 글씨, 별도 박스 X
- 출처는 슬라이드 하단 한 줄 `[N] reference` 또는 URL

---

## (e) Summary / Conclusion 슬라이드

```
┌──────────────────────────────────────────────────────────────────┐
│  Summary                                                         │  ← 40pt Bold
│                                                                  │
│  • New integer only quantization algorithm with only INT         │  ← 결론 문장
│    multiplication, addition, and bit shifting                    │     1단 2~4개
│      • No FP32 arithmetic and not even integer division for      │  ← 2단 디테일
│        the entire inference                                      │
│  • No accuracy degradation for INT8 (up to 5% higher than prior  │
│    SOTA from Google)                                             │
│  • Novel ILP formulation for mixed-precision INT4/INT8           │
│    quantization                                                  │
│      • Optimal trade-offs between model size, latency, and       │
│        accuracy                                                  │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

**규칙**: (c)와 동일 구조 — Summary 슬라이드라고 특별히 다른 디자인 적용 X.

---

## ❌ 안티패턴 비교

### Bad: 마케팅 톤 (지도교수님 스타일이 절대 아님)

```
┌──────────────────────────────────────────────────────────────────┐
│ ╔════════ 파란 웨이브 데코 ════════╗                                │
│ ║ ⓞ②  Motivation                 ║                                │  ← 챕터 뱃지 X
│ ╚═══════════════════════════════════╝                                │
│                                                                  │
│   FP16 softmax is the last bottleneck                            │  ← 카피 톤 헤드라인 X
│                                                                  │
│   ┌───────────────────────┐ ┌──────────────────────┐             │
│   │ "Integer Tensor Cores │ │ IMMA vs HMMA         │             │  ← 라운드 카드 X
│   │  deliver 2× peak..."  │ │ ┃ 348K ops/cycle ┃   │             │     KPI 박스 X
│   │                       │ │ ┗━━━━━━━━━━━━━━━━┛   │             │
│   │ → Gap: no prior...    │ │ Energy headroom      │             │
│   └───────────────────────┘ │ ┃ 18.8% ┃            │             │
│                             └──────────────────────┘             │
│                                                                  │
│                                                       2/15       │
└──────────────────────────────────────────────────────────────────┘
```

### Good: 같은 콘텐츠를 지도교수님 스타일로

```
┌──────────────────────────────────────────────────────────────────┐
│  Motivation                                                      │  ← 40pt Bold 검정
│                                                                  │
│  • Integer Tensor Cores deliver [2× peak throughput]             │  ← 빨강 인라인
│      • IMMA: 348K ops/cycle vs HMMA: 174K ops/cycle              │
│        (RTX 5090, 170 SMs)                                       │
│                                                                  │
│  • Every prior FlashAttention kernel still depends on FP softmax │
│      • [Energy headroom blocked: 18.8%]                          │  ← 빨강 인라인
│        vs FP16 FlashAttention-2 on workload A2                   │
│                                                                  │
│  • [No fused integer-only kernel has closed this gap.]           │  ← 결론 빨강
│                                                                  │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

**차이점**:
- 챕터 뱃지 → 일반 슬라이드 제목으로
- 라운드 카드 + KPI 박스 → 들여쓰기 불릿
- 카피 톤 헤드라인 → 직설적 명사구 제목 ("Motivation")
- 강조색 풀 채움 박스 → 빨강 인라인 단어
- 페이지 번호 데코 박스 → 우하단 작은 회색 텍스트(또는 생략)

---

## 변형 — 두 칼럼 비교가 정말 필요할 때

```
┌──────────────────────────────────────────────────────────────────┐
│  Pros vs Cons                                                    │
│                                                                  │
│   Pros                          Cons                             │  ← 28pt Bold 검정
│      • Inductive bias              • Local representations       │
│      • Variably-sized datasets     • [Weak data scalability]     │  ← 빨강 인라인
│      • Fast                                                      │
│      • Accurate                                                  │
│      • General                                                   │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

- 그냥 들여쓰기 불릿 두 그룹을 좌·우 세로로 배치
- 카드 박스로 감싸지 않는다
- 가운데 세로 구분선도 그리지 않는다 (여백으로 분리)

---

## 슬라이드 종류별 사이즈 빠른 참조

| 요소 | A포맷 (16:9) | B포맷 (4:3) |
|---|---|---|
| 메인 타이틀 (cover) | 48~60pt Bold | 32~40pt Bold (청록 띠 안 흰 글씨) |
| 슬라이드 제목 | 40~44pt Bold 검정 | 28~32pt Bold 청록 |
| 본문 1단 불릿 | 24~28pt Bold 검정 | 18~22pt Bold 검정 |
| 본문 2단 불릿 | 20~22pt Bold 검정 | 14~18pt Regular 검정/회색 |
| 캡션·인용 | 12~14pt Regular | 10~12pt Regular 회색 |

---

# §A2 — 그림 중심 (외부 학회 oral)

A1과 캔버스/색/폰트는 동일. 캡션·헤드라인은 살짝 작게 (그림이 시선을 가져가야 하므로).
**핵심: 1 슬라이드 = 1 큰 그림 + 1 헤드라인 + 0~2 캡션**.

## §A2-(c) 본문 슬라이드 (Background / Method / Result 모두 이 패턴)

### 와이어프레임 — Background 예 (Tri Dao Stanford 슬라이드 8 패턴)

```
┌──────────────────────────────────────────────────────────────────┐
│  Background: GPU Compute Model & Memory Hierarchy                │  ← 36~40pt Bold 좌상단
│                                                                  │
│   ┌──────────────────┐    ┌─────────────────────────────────┐    │
│   │ 1. Inputs HBM    │    │ Streaming Multiprocessors       │    │
│   │ 2. Move to SRAM  │    │  ┌────┐  ┌────┐  ┌────┐         │    │
│   │ 3. Output → HBM  │    │  │SRAM│  │SRAM│  │SRAM│ ...     │    │
│   └──────────────────┘ → │  └────┘  └────┘  └────┘         │    │
│                          │  Slow Data Transfer ↓            │    │
│                          │      ┌─────────────────┐         │    │
│                          │      │      HBM        │         │    │  ← 직접 그린 도형
│                          │      └─────────────────┘         │    │     (python-pptx
│                          └─────────────────────────────────┘    │      add_shape +
│                          ┌─────────────────────────────────┐    │      add_connector)
│                          │ SRAM: 19 TB/s (20 MB)           │    │
│                          │ HBM:  1.5 TB/s (40 GB)          │    │  ← 빨강 강조
│                          └─────────────────────────────────┘    │
│                                                                  │
│   Can we exploit the memory asymmetry to get speed up?           │  ← 1줄 캡션 (질문)
│   With IO-awareness (accounting for R/W to different levels of memory)│
│   Source: Horace He, "Making Deep Learning Go Brrrr From First Principles" │  ← 출처
└──────────────────────────────────────────────────────────────────┘
```

### 와이어프레임 — Method 예 (논문 figure + 빨강 강조)

```
┌──────────────────────────────────────────────────────────────────┐
│  ScaleRelease: preventing tile-wise scale explosion              │
│                                                                  │
│   Without ScaleRelease              With ScaleRelease (ours)     │
│   ┌──────────────────┐              ┌──────────────────┐         │
│   │ tile1: ×s        │              │ tile1: ×s, RELEASE│         │
│   │ tile2: ×s²       │              │ tile2: ×s, RELEASE│         │
│   │ tile3: ×s³ →OF   │   ⇒          │ tile3: ×s, RELEASE│         │
│   │ ...              │              │ ...               │         │
│   │ Scale BLOWS UP   │              │ Scale STAYS BOUNDED│         │
│   └──────────────────┘              └──────────────────┘         │
│        (matplotlib                       (matplotlib)             │
│         growing bars)                     flat bars               │
│                                                                  │
│   → SQNR +6.7 dB over I-ViT (A2, batch=8)                         │  ← 1줄 결과 (빨강)
│   Table 4, paper §4.2                                            │
└──────────────────────────────────────────────────────────────────┘
```

### 와이어프레임 — Result 예 (Tri Dao 슬라이드 3 패턴)

```
┌──────────────────────────────────────────────────────────────────┐
│  Up to 8.53× latency speedup over integer-only baseline          │
│                                                                  │
│  Context: ViT/DeiT/Swin attention,                               │  ← 좌측 작은 텍스트
│  batch={1,8}, RTX 5090,                                          │
│  baseline = I-ViT (best                                          │
│  prior integer-only kernel)                                      │
│                                                                  │
│                    ┌─────────────────────────────────┐           │
│                    │     Latency (μs) bar chart      │           │  ← 큰 차트 (matplotlib)
│                    │  100 ┤                          │           │
│                    │   80 ┤  ███                     │           │
│                    │   60 ┤  ███ ┃ 8.53× ↓ (red)     │           │  ← 화살표는 차트
│                    │   40 ┤  ███                     │           │     안에 직접 그림
│                    │   20 ┤  ███ ▏▏▏                 │           │
│                    │    0 └────────────────          │           │
│                    │       I-ViT  QFlash             │           │
│                    └─────────────────────────────────┘           │
│                                                                  │
│   Table 1, workloads A3/A4, paper §4.1 (corrected 2026-05-11)    │
└──────────────────────────────────────────────────────────────────┘
```

## §A2 — 좋은 vs 나쁜 비교 (같은 콘텐츠)

### Bad: 텍스트 불릿으로 채움 (= A1을 잘못 적용)

```
┌──────────────────────────────────────────────────────────────────┐
│  Background                                                      │
│                                                                  │
│  • How FlashAttention works                                      │
│      • Tiles Q/K/V into SRAM blocks to avoid full N×N            │
│      • Online softmax: running max & sum updated per tile —      │
│        numerically stable but requires FP arithmetic             │
│      • Result: IO-efficient, but FP-unit dependent at every tile │
│        boundary                                                  │
│                                                                  │
│  • Why integer is attractive                                     │
│      • IMMA (INT8): 348K ops/cycle vs HMMA (FP16): 174K ...      │
│      • INT8 tensors: 2× smaller memory bandwidth pressure        │
│      • No prior work fuses all attention ops into INT-only kernel│
│                                                                  │
│  • Gap: tiled online softmax has no integer equivalent           │
│                                                                  │
│  FlashAttention [Dao et al., 2022]                               │
└──────────────────────────────────────────────────────────────────┘
```

### Good: 같은 콘텐츠를 그림으로

```
┌──────────────────────────────────────────────────────────────────┐
│  Tile-based attention is fast — but locked to FP softmax         │
│                                                                  │
│         ┌──────┐    ┌──────┐    ┌──────┐                         │
│         │ tile │    │ tile │    │ tile │                         │  ← Q/K/V를
│         │  Q   │ ×  │  K^T │ →  │softmax│ → ... (FP only!)       │     색칠 박스로
│         └──────┘    └──────┘    └──────┘                         │     시각화
│                                       ↑                          │
│                              [FP softmax — bottleneck (red)]     │  ← 빨강 강조
│                                                                  │
│   IMMA peak: 348K ops/cycle    HMMA peak: 174K ops/cycle         │  ← 핵심 숫자
│             ━━━━━━━━━━━━━━━━ 2× ━━━━━━━━━━━━━━━━ (red bar)        │     1줄
│                                                                  │
│   FlashAttention [Dao et al., 2022]; RTX 5090 specs (NVIDIA, 2025)│
└──────────────────────────────────────────────────────────────────┘
```

## §A2 — Method 슬라이드 변환 예

| 콘텐츠 | A1 (Bad for external talk) | A2 (Good) |
|---|---|---|
| ScaleRelease 설명 | "tile마다 스케일 곱..." 불릿 5줄 | 2개 작은 시퀀스 다이어그램 (without/with) + 1줄 결과 |
| ShiftExp2 설명 | "정수 나눗셈 vs 시프트..." 불릿 4줄 | 수식 PNG 2개 (before/after) + 1줄 캡션 |
| Three Challenges | C1·C2·C3 텍스트 카드 3개 | 3개 시각 비유 도형 (스케일 폭발 그래프, 나눗셈 막힘 도형, 색칠 그리드 비교) |

## §A2 — 절대 안 되는 것

- ❌ 1단 불릿 4개 이상 → 그림으로 변환
- ❌ 그림이 슬라이드의 1/3 이하 면적 → 키우거나 텍스트를 줄여야 함
- ❌ Result 슬라이드: 차트 + KPI 텍스트 불릿 동시 표기 → 차트 안에 라벨/화살표로 통합
- ❌ Background 슬라이드를 텍스트만으로 → 반드시 도형 1개 이상

---

# §A2-tmpl — 양식 우선 모드 (advisor가 양식을 직접 준 경우)

`presentation/IJCAI2026.pptx` (advisor 제공, 2026-05-11) 기준의 와이어프레임.
**A2-tmpl은 양식의 시각 요소(Paperlogy 폰트, 챕터 뱃지 "01", 라벨 띠, #173C8B/#0673F9 색)를 그대로 keep하고, 콘텐츠만 A2 밀도(1 그림 + 1 헤드라인 + ≤2 캡션)로 채운다.**

## §A2-tmpl — 표지 슬라이드 (양식의 `1_제목 슬라이드` 레이아웃)

```
┌──────────────────────────────────────────────────────────────────┐
│                                                                  │
│                                                                  │
│   QFlash: Bridging Quantization and Memory Efficiency in         │  ← 39pt Paperlogy
│   Vision Transformer Attention                                   │     SemiBold 검정
│                                                                  │
│                                                                  │
│   Sehyeon Oh, Yongin Kwon, Jemin Lee                             │  ← 25pt Paperlogy
│                                                                  │     #0673F9 파랑
│   UST/ETRI, PNU, JBNU                                            │     (양식이 정한 색)
│                                                                  │
│   International Joint Conferences on Artificial Intelligence     │
│   (IJCAI) 2026 — Main Track Oral                                 │
│                                                                  │
│   Presenter: Sehyeon Oh                                          │
│   https://github.com/EfficientCompLab/qflash                     │
│   2026                                                           │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

핵심: **빨강 강조 사용 X** — 양식이 빨강을 안 쓴다. 표지에서 advisor가 강조한 색은 부제 #0673F9.

## §A2-tmpl — 본문 슬라이드 (양식의 `Title and body` 레이아웃)

```
┌──────────────────────────────────────────────────────────────────┐
│  ┌──┐                                                  [ 5/16 ] │  ← 양식 챕터 뱃지
│  │02│  Background                                                │     34pt #173C8B
│  └──┘                                                            │     (양식 그대로 keep)
│                                                                  │
│  Background — FlashAttention                                     │  ← 양식 라벨 띠
│  ────────────────────────────────────────────────────────────── │     (섹션명 채움)
│                                                                  │
│  FlashAttention: tile-based, but FP-dependent                    │  ← 32pt 헤드라인
│                                                                  │     (논문 제목 톤)
│                                                                  │
│   [                                                          ]   │
│   [                                                          ]   │
│   [          Q × K^T → softmax → ×V                          ]   │  ← 본문 콘텐츠 영역
│   [          (행렬 시각화 + softmax FP 강조)                 ]   │     50%↑ 차지
│   [                                                          ]   │
│   [                                                          ]   │
│                                                                  │
│  Softmax requires FP — no integer-only equivalent in the kernel  │  ← 캡션 1줄
│                                                                  │     (양식 본문 색)
│                                                                  │
│  FlashAttention [Dao et al., 2022]                               │  ← 출처 작은 글씨
└──────────────────────────────────────────────────────────────────┘
```

핵심:
- 챕터 번호 "02" 뱃지 = 양식이 정한 다크블루 #173C8B 그대로 — **A1/A2-fig라면 안티패턴이지만 A2-tmpl에서는 keep**
- 폰트 = Paperlogy 6 SemiBold 그대로 — KoPub로 교체 X
- 라벨 띠 = 양식이 둔 자리에 섹션명 채움
- 본문 콘텐츠 영역에 **그림 1개**만 두고 텍스트는 헤드라인 + 캡션 1줄

## §A2-tmpl — 결과 슬라이드 (Latency)

```
┌──────────────────────────────────────────────────────────────────┐
│  ┌──┐                                                  [ 9/16 ] │
│  │05│  Evaluation                                                │
│  └──┘                                                            │
│                                                                  │
│  Evaluation — Latency                                            │
│  ────────────────────────────────────────────────────────────── │
│                                                                  │
│  Up to 8.53× latency speedup over integer-only baseline          │  ← 헤드라인이
│                                                                  │     KPI 표현
│                                                                  │
│   [                                                          ]   │
│   [        Latency bar chart (batch=8)                       ]   │
│   [        — KPI 화살표·숫자는 차트 안에 직접 그림           ]   │
│   [                                                          ]   │
│                                                                  │
│  ViT/DeiT batch=8: 6.73× geomean (16.74 μs)                      │  ← 캡션 1줄
│                                                                  │
│  Table 1, workloads A3/A4, paper §4.1                            │
└──────────────────────────────────────────────────────────────────┘
```

KPI 텍스트 불릿으로 또 반복 X — 차트 안 라벨이 KPI를 담는다.

## §A2-tmpl — 절대 안 되는 것

- ❌ 양식의 챕터 뱃지 "01"을 *제거* (양식 디자인 거스름)
- ❌ Paperlogy를 *KoPub로 교체* (양식 폰트가 advisor 선택)
- ❌ 부제 #0673F9를 *검정으로 변경* (양식 색 거스름)
- ❌ 양식이 안 쓴 *빨강을 강조로 추가* (양식 디자인 외 색 도입 — 사용자 피드백 후에만 검토)
- ❌ 1단 불릿 4개↑ (콘텐츠 밀도는 A2 원칙 그대로)
- ❌ 그라디언트 KPI 박스를 *내가 추가* (양식이 안 쓴 장식)
