# 케이블 그로밋 (Cable Grommet)

- 파일: `/Users/lch/OpenSCAD/001 Cable Grommet/cable_grommet.scad` (맥 로컬, 단일 파일, 라이브러리 없음)
- 원본: Unity ProBuilder 프로젝트 `/Users/lch/Unity/ProBuilder` 의 `Assets/ProBuilder/Scenes/001 Cable Grommet.unity`

## 편집 규칙

- 이 모델은 AI 도구로만 수정한다. `.scad` 에는 설명 주석을 달지 않고, 근거/의도/주의사항은 이 문서에 기록한다.
- `/* [탭 이름] */`, `/* [Hidden] */` 은 OpenSCAD Customizer 탭 문법이므로 유지한다.

## 형상

- 속이 찬 원기둥에서 중심축까지 부채꼴 `gap` 을 잘라낸 모양. 케이블은 잘린 틈으로 지나간다.
- 지름 47.6, 높이 35.4 는 원본 최종값이다. 원본은 원기둥 48 x 34.5 에 Transform 스케일 (0.9916667, 1.0260869) 을 곱해 이 크기를 만들었다.
- `gap` 45° 는 원본에서 64분할 중 8칸을 지운 값이다.
- 원본은 64각형이다. 여기서는 `$fn = 128` 로 더 둥글게 뽑는다. 원본과 똑같은 64각형이 필요하면 `$fn = 64`.
