# Next.js 16 Starter Kit

Next.js 16 App Router를 기반으로 한 현대적이고 확장 가능한 웹 개발 스타터 키트입니다.

## 🚀 기술 스택

- **Next.js 16** - React 프레임워크 (App Router)
- **React 19** - Stable 버전
- **TypeScript** - 타입 안정성
- **TailwindCSS v4** - CSS 프레임워크 (CSS-first)
- **shadcn/ui** - 재사용 가능한 UI 컴포넌트
- **Lucide React** - 아이콘 라이브러리
- **ESLint** - 코드 품질 관리

## 📁 프로젝트 구조

```
.
├── app/                    # Next.js App Router
│   ├── layout.tsx         # 루트 레이아웃
│   ├── page.tsx           # 홈 페이지
│   └── globals.css        # 전역 스타일 (TailwindCSS v4)
├── components/            # React 컴포넌트
│   └── ui/                # shadcn/ui 컴포넌트
├── lib/                   # 유틸리티 함수
├── public/                # 정적 파일
├── package.json           # 프로젝트 의존성
├── tsconfig.json          # TypeScript 설정
├── postcss.config.mjs     # PostCSS 설정 (ESM)
├── components.json        # shadcn/ui 설정
├── eslint.config.mjs      # ESLint 설정
└── next.config.ts         # Next.js 설정
```

## 🛠️ 설치 및 실행

### 1. 의존성 설치

```bash
npm install
```

또는 `yarn`, `pnpm`, `bun` 사용 가능:

```bash
yarn install
pnpm install
bun install
```

### 2. 개발 서버 실행

```bash
npm run dev
```

브라우저에서 [http://localhost:3000](http://localhost:3000)을 열면 결과를 확인할 수 있습니다.

### 3. 프로덕션 빌드

```bash
npm run build
npm start
```

## 📝 주요 특징

### TypeScript 지원
- 완전한 타입 안정성
- 개발 시 IDE 자동완성 지원

### TailwindCSS v4 (CSS-first)
- 사전 구성된 색상 시스템 (라이트/다크 모드)
- `@theme inline`을 사용한 CSS 변수 매핑
- 반응형 디자인 기본 지원
- 커스텀 테마 변수

### shadcn/ui 컴포넌트
- Button
- Card
- 커스텀 컴포넌트 추가 가능 (`npx shadcn@latest add <component>`)

## 🎨 스타일링 가이드

### 색상 시스템
전역 CSS 변수를 통한 테마 관리:

```css
--background    /* 배경색 */
--foreground    /* 텍스트색 */
--primary       /* 주색 */
--secondary     /* 보조색 */
--destructive   /* 위험/삭제 */
--muted         /* 흐린색 */
--accent        /* 강조색 */
```

### 클래스 작성
Tailwind CSS 유틸리티 클래스 사용:

```tsx
<div className="bg-primary text-primary-foreground p-4 rounded-md">
  콘텐츠
</div>
```

## 📦 자주 사용하는 명령어

```bash
# 개발
npm run dev

# 빌드
npm run build

# 프로덕션 시작
npm start

# 린트 확인
npm run lint
```

## 🔒 환경 변수

`.env.example` 파일을 참고하여 `.env.local` 파일을 생성하세요:

```bash
cp .env.example .env.local
```

공개 환경 변수는 `NEXT_PUBLIC_` 접두사를 사용합니다.

## 📚 학습 자료

- [Next.js 문서](https://nextjs.org/docs)
- [React 문서](https://react.dev)
- [TypeScript 문서](https://www.typescriptlang.org/docs)
- [Tailwind CSS 문서](https://tailwindcss.com/docs)
- [shadcn/ui 문서](https://ui.shadcn.com)
- [Lucide React](https://lucide.dev)

## 📄 라이선스

MIT

## 🤝 기여

이 스타터 키트를 개선하는데 기여하고 싶다면 이슈를 열거나 풀 리퀘스트를 제출해주세요.
