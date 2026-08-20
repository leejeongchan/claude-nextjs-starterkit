"use client";

import { useState, useEffect } from "react";
import { Moon, Sun } from "lucide-react";
import { Button } from "@/components/ui/button";

export function ThemeToggle() {
  const [theme, setTheme] = useState<"light" | "dark" | "system">("system");
  const [mounted, setMounted] = useState(false);

  // 현재 적용되는 실제 테마 계산
  const getComputedTheme = (currentTheme: "light" | "dark" | "system"): "light" | "dark" => {
    if (currentTheme === "system") {
      return window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
    }
    return currentTheme;
  };

  useEffect(() => {
    setMounted(true);
    const stored = localStorage.getItem("theme") as "light" | "dark" | "system" | null;
    if (stored) {
      setTheme(stored);
    }
  }, []);

  useEffect(() => {
    if (!mounted) return;

    const html = document.documentElement;
    const computedTheme = getComputedTheme(theme);

    if (computedTheme === "dark") {
      html.classList.add("dark");
      html.classList.remove("light");
      html.style.colorScheme = "dark";
    } else {
      html.classList.remove("dark");
      html.classList.add("light");
      html.style.colorScheme = "light";
    }
  }, [theme, mounted]);

  // OS 테마 변경 감지
  useEffect(() => {
    if (theme !== "system") return;

    const mediaQuery = window.matchMedia("(prefers-color-scheme: dark)");
    const handleChange = () => {
      const html = document.documentElement;
      const newComputedTheme = getComputedTheme("system");
      if (newComputedTheme === "dark") {
        html.classList.add("dark");
        html.classList.remove("light");
        html.style.colorScheme = "dark";
      } else {
        html.classList.remove("dark");
        html.classList.add("light");
        html.style.colorScheme = "light";
      }
    };

    mediaQuery.addEventListener("change", handleChange);
    return () => mediaQuery.removeEventListener("change", handleChange);
  }, [theme]);

  const toggleTheme = () => {
    const computedTheme = getComputedTheme(theme);
    // computedTheme 기준으로 토글
    const newTheme = computedTheme === "light" ? "dark" : "light";
    setTheme(newTheme);
    localStorage.setItem("theme", newTheme);
  };

  if (!mounted) {
    return <Button variant="ghost" size="icon" disabled />;
  }

  // 렌더링은 computedTheme 기준으로
  const computedTheme = getComputedTheme(theme);

  return (
    <Button
      variant="ghost"
      size="icon"
      onClick={toggleTheme}
      title={computedTheme === "light" ? "다크 모드로 전환" : "라이트 모드로 전환"}
    >
      {computedTheme === "light" ? (
        <Moon className="w-5 h-5" />
      ) : (
        <Sun className="w-5 h-5" />
      )}
    </Button>
  );
}
