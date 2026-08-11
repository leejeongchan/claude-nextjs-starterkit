# CLAUDE.md

이 파일은 Claude Code (claude.ai/code)가 이 저장소에서 작업할 때 참고할 프로젝트 가이드입니다.

## 프로젝트 개요

Next.js 16 App Router 기반의 현대적 웹 개발 스타터 키트입니다. TypeScript, TailwindCSS v4 (CSS-first), shadcn/ui를 사전 구성한 빠른 시작 템플릿입니다.

**주요 기술 스택:**
- **Next.js 16** (App Router)
- **React 19**
- **TypeScript 5**
- **TailwindCSS v4** (CSS 변수 기반)
- **shadcn/ui** (Radix UI + Tailwind)
- **Lucide React** (아이콘)

## 프로젝트 구조

```
.
├── app/                    # Next.js App Router
│   ├── layout.tsx         # 루트 레이아웃 (메타데이터, 전역 CSS 임포트)
│   ├── page.tsx           # 홈 페이지 (마케팅 랜딩 페이지)
│   └── globals.css        # 전역 스타일 (TailwindCSS v4, CSS 변수 정의)
├── components/
│   ├── ui/                # shadcn/ui 컴포넌트 (button, card 등)
│   └── theme-toggle.tsx   # 다크/라이트 모드 토글 (클라이언트 컴포넌트)
├── lib/
│   └── utils.ts           # 유틸리티 함수 (cn() 포함)
└── public/                # 정적 파일
```

## 개발 명령어

| 명령어 | 설명 |
|--------|------|
| `npm run dev` | 개발 서버 실행 (http://localhost:3000) |
| `npm run build` | 프로덕션 빌드 생성 |
| `npm start` | 프로덕션 서버 실행 |
| `npm run lint` | ESLint 코드 검사 |

## 아키텍처 노트

### 테마 시스템 (다크/라이트 모드)

**CSS 변수 기반 테마 구현:**
- `globals.css`에서 라이트/다크 CSS 변수를 별도로 정의
- `html.light` / `html.dark` 클래스로 테마 제어
- TailwindCSS v4의 `@theme inline`으로 CSS 변수를 Tailwind 색상으로 매핑

**ThemeToggle 컴포넌트 동작:**
- 클라이언트 컴포넌트 (`"use client"` 선언)
- 사용자의 테마 선택을 localStorage에 저장
- 시스템 기본값(`prefers-color-scheme`) 자동 감지 지원
- 초기 렌더링 시 비활성화하여 hydration 오류 방지

**테마 전환 플로우:**
```
사용자 토글 클릭
  ↓
setTheme() 상태 업데이트
  ↓
localStorage에 선택값 저장
  ↓
html.classList에서 dark/light 클래스 추가/제거
  ↓
CSS 변수 값 변경 (globals.css의 html.dark / html.light 선택자)
  ↓
UI 컴포넌트 자동 리렌더링 (색상 변수 기반)
```

**색상 변수 예시:**
```css
/* 라이트 모드 */
:root {
  --background: 0 0% 100%;      /* 흰색 배경 */
  --foreground: 0 0% 3.6%;      /* 거의 검은색 텍스트 */
}

/* 다크 모드 */
@media (prefers-color-scheme: dark) {
  :root {
    --background: 0 0% 3.6%;    /* 거의 검은색 배경 */
    --foreground: 0 0% 98%;     /* 거의 흰색 텍스트 */
  }
}

/* 명시적 클래스 오버라이드 */
html.light {
  --background: 0 0% 100%;
}

html.dark {
  --background: 0 0% 3.6%;
}
```

### 컴포넌트 구조

**shadcn/ui 컴포넌트 아키텍처:**
- `components/ui/`에 shadcn/ui 컴포넌트 배치 (공유 가능한 UI 컴포넌트)
- `components/` 루트에 페이지별 커스텀 컴포넌트 배치
- `@radix-ui/react-slot`로 컴포지션 패턴 지원 (as prop)
- `class-variance-authority`로 컴포넌트 variants 관리
- `clsx` + `tailwind-merge`로 동적 클래스 안전 생성

**새 shadcn/ui 컴포넌트 추가:**
```bash
# 대화형 프롬프트
npx shadcn@latest add

# 또는 직접 지정
npx shadcn@latest add button card dialog
```

**컴포넌트 작성 패턴:**
```tsx
// components/ui/custom-button.tsx
import { cn } from "@/lib/utils";

interface CustomButtonProps
  extends React.ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: "primary" | "secondary";
}

export function CustomButton({
  variant = "primary",
  className,
  ...props
}: CustomButtonProps) {
  return (
    <button
      className={cn(
        "px-4 py-2 rounded-md font-medium transition-colors",
        variant === "primary" && "bg-primary text-primary-foreground",
        variant === "secondary" && "bg-secondary text-secondary-foreground",
        className
      )}
      {...props}
    />
  );
}
```

### Next.js 16 변경사항

AGENTS.md의 경고 사항 참고: Next.js 16은 이전 버전과 API, 컨벤션, 파일 구조가 크게 다를 수 있습니다.

- 공식 문서 확인: `node_modules/next/dist/docs/`
- 사용 중단된 기능은 마이그레이션 가이드 참고

## 코드 스타일

- **들여쓰기:** 2칸 (ESLint 설정)
- **네이밍:** camelCase (변수/함수), PascalCase (컴포넌트)
- **타입:** TypeScript strict 모드
- **경로 별칭:** `@/*`로 루트 기준 임포트 (tsconfig.json 설정)

## 주요 특징

### TailwindCSS v4 (CSS-first 접근)

TailwindCSS v4는 CSS 기반 설정을 지원합니다. `globals.css`에서 CSS 변수를 정의하면 Tailwind가 자동으로 인식합니다:

```css
/* globals.css */
@import "tailwindcss";

:root {
  --primary: 0 0% 9%;
  --secondary: 0 0% 96.1%;
  /* ... 다른 색상 변수들 */
}

@theme inline {
  --color-primary: hsl(var(--primary));
  --color-secondary: hsl(var(--secondary));
  /* ... */
}
```

정의한 CSS 변수를 Tailwind 유틸리티 클래스로 바로 사용:
```tsx
<div className="bg-primary text-primary-foreground">
  // 배경색: primary, 텍스트색: primary-foreground 적용
</div>
```

**주의:** v3와 달리 v4는 PostCSS 설정이 간소화되었으므로 `postcss.config.mjs` 파일 수정 시 주의하세요.

### 반응형 디자인

기본 Tailwind 반응형 프리픽스 지원:
```tsx
<div className="grid grid-cols-1 md:grid-cols-3 gap-6">
```

### 아이콘

Lucide React 사용 (tree-shakeable):
```tsx
import { Moon, Sun, ArrowRight } from "lucide-react";
```

## 개발 팁 및 주의사항

### 클라이언트 컴포넌트 vs 서버 컴포넌트
- **서버 컴포넌트 (기본값):** 데이터베이스 접근, 민감한 정보 처리 가능
- **클라이언트 컴포넌트 (`"use client"`):** 인터랙티브 상태 관리, 이벤트 핸들러, 훅 사용 필요

ThemeToggle처럼 사용자 인터랙션이 필요하면 클라이언트 컴포넌트로 표시하세요:
```tsx
"use client";
import { useState } from "react";
```

### 이미지 최적화
Next.js의 `next/image` 사용으로 자동 최적화:
```tsx
import Image from "next/image";

<Image
  src="/logo.png"
  alt="로고"
  width={64}
  height={64}
/>
```

### 경로 별칭 사용
`@/*` 별칭으로 깊은 경로 임포트 간소화:
```tsx
// ✅ 권장
import { cn } from "@/lib/utils";
import { Button } from "@/components/ui/button";

// ❌ 피하세요
import { cn } from "../../../lib/utils";
```

### ESLint 규칙
- 사용하지 않는 변수 제거
- React 훅 의존성 배열 확인
- 콘솔 로그 제거 (프로덕션)

실행: `npm run lint`

## 배포 전 체크리스트

- [ ] 환경 변수 설정 (`.env.local`, `.env.production`)
- [ ] `metadata.title`, `metadata.description` 업데이트 (app/layout.tsx)
- [ ] 불필요한 페이지/컴포넌트 정리
- [ ] 이미지 최적화 (next/image 사용)
- [ ] 빌드 성공 확인 (`npm run build`)
- [ ] ESLint 경고 해결 (`npm run lint`)
- [ ] 라이트/다크 모드 테스트
- [ ] 반응형 디자인 테스트 (모바일, 태블릿, 데스크톱)
- [ ] 성능 측정 (`npm run build` 출력 확인)

## 일반적인 문제 해결

**문제: 테마 변경 후 색상이 적용되지 않음**
- 해결: `globals.css`에서 CSS 변수를 정확히 정의했는지 확인
- `html.dark` / `html.light` 클래스가 HTML 요소에 추가되는지 개발자 도구에서 확인

**문제: 클라이언트 컴포넌트에서 hydration 오류**
- 해결: `useEffect`에서 상태를 초기화하고, 마운트 전에 렌더링하지 않기
- ThemeToggle처럼 `mounted` 상태로 제어하기

**문제: Tailwind 클래스가 적용되지 않음**
- 확인: 클래스명이 정확한지 확인 (오타 없는지)
- `className`은 동적이면 문자열 연결로 작성 (템플릿 리터럴 사용)

```tsx
// ✅ 올바름
className="bg-primary"
className={`bg-${color}`}  // 동적일 때

// ❌ 잘못됨
className={`bg-${color}`}  // Tailwind JIT가 인식 못함
```

## 참고 자료 및 문서

**공식 문서:**
- [Next.js 16 공식 가이드](https://nextjs.org/docs)
- [React 19 문서](https://react.dev)
- [TypeScript 가이드](https://www.typescriptlang.org/docs)

**스타일링 및 컴포넌트:**
- [TailwindCSS v4 업그레이드 가이드](https://tailwindcss.com/docs/upgrade-guide)
- [shadcn/ui 문서 및 컴포넌트 라이브러리](https://ui.shadcn.com)
- [Lucide React 아이콘 갤러리](https://lucide.dev)

**관련 라이브러리:**
- [Radix UI (접근성 우선 컴포넌트)](https://www.radix-ui.com)
- [class-variance-authority (컴포넌트 variants)](https://cva.style)
- [tailwind-merge (Tailwind 클래스 충돌 해결)](https://github.com/dcastil/tailwind-merge)
