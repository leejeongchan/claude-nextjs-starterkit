import { ArrowRight, Zap, Code2, Palette } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { ThemeToggle } from "@/components/theme-toggle";

export default function Home() {
  return (
    <div className="min-h-screen bg-gradient-to-b from-background to-muted">
      {/* 네비게이션 */}
      <nav className="border-b">
        <div className="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-4 flex justify-between items-center">
          <div className="flex items-center gap-2">
            <Code2 className="w-6 h-6" />
            <span className="font-bold text-lg">NextJS Starter</span>
          </div>
          <div className="flex items-center gap-2">
            <ThemeToggle />
            <Button variant="outline">GitHub</Button>
          </div>
        </div>
      </nav>

      {/* 히어로 섹션 */}
      <section className="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-20">
        <div className="text-center space-y-8">
          <div className="space-y-4">
            <h1 className="text-4xl sm:text-6xl font-bold tracking-tight">
              Next.js 16과 함께
              <br />
              <span className="text-primary">빠르게 시작하세요</span>
            </h1>
            <p className="text-xl text-muted-foreground max-w-2xl mx-auto">
              TypeScript, TailwindCSS, shadcn/ui가 사전 구성된 현대적인 웹 개발 스타터 키트
            </p>
          </div>

          <div className="flex gap-4 justify-center">
            <Button size="lg" className="gap-2">
              시작하기
              <ArrowRight className="w-4 h-4" />
            </Button>
            <Button variant="outline" size="lg">
              문서 보기
            </Button>
          </div>
        </div>
      </section>

      {/* 기능 카드 섹션 */}
      <section className="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-20">
        <h2 className="text-3xl font-bold text-center mb-12">주요 기능</h2>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
          <FeatureCard
            icon={<Zap className="w-6 h-6 text-primary" />}
            title="빠른 성능"
            description="Next.js 16의 최신 기능으로 극도로 최적화된 성능 제공"
          />
          <FeatureCard
            icon={<Code2 className="w-6 h-6 text-primary" />}
            title="TypeScript"
            description="완전한 타입 안정성과 개발자 경험 개선"
          />
          <FeatureCard
            icon={<Palette className="w-6 h-6 text-primary" />}
            title="스타일링"
            description="TailwindCSS v4와 shadcn/ui 컴포넌트로 아름다운 UI 구현"
          />
        </div>
      </section>

      {/* 기술 스택 섹션 */}
      <section className="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-20">
        <div className="bg-card border rounded-lg p-8">
          <h2 className="text-2xl font-bold mb-6">포함된 기술 스택</h2>
          <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
            {[
              { name: "Next.js 16", version: "App Router" },
              { name: "React 19", version: "최신 버전" },
              { name: "TypeScript", version: "5.6+" },
              { name: "TailwindCSS", version: "4.0" },
              { name: "shadcn/ui", version: "Latest" },
              { name: "Lucide React", version: "Icons" },
              { name: "ESLint", version: "9.0+" },
              { name: "PostCSS", version: "8.4+" },
            ].map((tech) => (
              <div key={tech.name} className="space-y-1">
                <p className="font-semibold">{tech.name}</p>
                <p className="text-sm text-muted-foreground">{tech.version}</p>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* 푸터 */}
      <footer className="border-t mt-20">
        <div className="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-8 text-center text-muted-foreground">
          <p>© {new Date().getFullYear()} Next.js Starter Kit. 모든 권리는 보유됩니다.</p>
        </div>
      </footer>
    </div>
  );
}

interface FeatureCardProps {
  icon: React.ReactNode;
  title: string;
  description: string;
}

function FeatureCard({ icon, title, description }: FeatureCardProps) {
  return (
    <Card>
      <CardHeader>
        <div className="mb-2">{icon}</div>
        <CardTitle>{title}</CardTitle>
      </CardHeader>
      <CardContent>
        <CardDescription>{description}</CardDescription>
      </CardContent>
    </Card>
  );
}
