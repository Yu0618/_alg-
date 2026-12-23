
# Lambda Calculus in Lean 4

## 一、專案簡介

本專案使用 Lean 4 實作簡化版的 Lambda Calculus（λ 演算）。

Lambda Calculus 是一種以函數抽象和函數應用為核心的計算模型，也是函數式程式語言的重要基礎。

本專案透過 Lean 定義 Lambda 表達式、變數替換及 Beta 化簡，並利用數學定理驗證運算結果。

## 二、專案目標

1. 使用 Lean 定義 Lambda 表達式。
2. 實作變數替換。
3. 實作 Beta 化簡。
4. 建立簡單的運算器。
5. 使用 Lean 定理驗證化簡結果。

## 三、Lambda Calculus 基本概念

Lambda Calculus 主要包含三種語法：

| 語法 | 意義 |
|---|---|
| x | 變數 |
| λx.M | 函數抽象 |
| M N | 函數應用 |

例如：

λx.x

代表恆等函數，輸入什麼就回傳什麼。

將函數套用到 y：

(λx.x) y → y

這個過程稱為 Beta 化簡（β-reduction）。

## 四、程式功能

### 1. Expr

使用 inductive 定義 Lambda 表達式。

包含：
- var：變數
- lam：函數抽象
- app：函數應用

### 2. subst

負責變數替換。

將表達式中的指定變數替換成另一個 Lambda 表達式。

### 3. betaOnce

執行一次 Beta 化簡。

例如：

(λx.x) y → y

### 4. evaluate

設定最大化簡步數，避免無限執行。

### 5. theorem

使用 Lean 定理檢查數學證明。

## 五、數學證明

### 範例一：恆等函數

```lean
theorem identity_beta :
    betaOnce identityApplied =
    some (var "y") := by
  rfl
```

證明：

(λx.x) y → y

### 範例二：Evaluator

```lean
theorem identity_evaluates :
    evaluate 1 identityApplied =
    var "y" := by
  rfl
```

證明恆等函數經過一次化簡後會得到 y。

### 範例三：變數遮蔽

```lean
theorem subst_shadowing
    (x : String)
    (body : Expr)
    (replacement : Expr) :
    subst x replacement (lam x body) =
    lam x body := by
  simp [subst]
```

證明當 Lambda 函數綁定了指定變數時，替換不會進入函數本體。

## 六、執行方式

### 安裝 Lean

https://lean-lang.org/install/

### 編譯專案

```bash
lake build
```

### 執行程式

```bash
lake env lean --run Main.lean
```

## 七、專案限制

目前使用字串作為變數名稱，尚未實作完整的變數改名（Alpha-renaming）及避免變數捕捉（Capture-avoiding substitution）。

目前的 evaluator 只執行最外層的一步 Beta 化簡，並透過 fuel 限制執行步數。

未來可以增加：

1. De Bruijn indices。
2. 完整的變數替換機制。
3. 多步 Beta 化簡。
4. Normal Order。
5. Applicative Order。
6. Church-Rosser 定理。

## 八、學習心得

透過這次專案，我了解到 Lambda Calculus 不只是數學上的抽象概念，也可以使用程式語言實際表示和運算。

我使用 Lean 定義變數、函數抽象及函數應用，並實作變數替換和 Beta 化簡，讓數學規則變成可以執行的程式。

另外，我也使用 Lean 的 theorem 驗證化簡結果，了解 Lean 不只是程式語言，也可以用來確認數學定理是否正確。

這次專案讓我更了解計算理論、函數式程式設計，以及形式化數學證明之間的關係。

## 十一、結論

本專案使用 Lean 4 實作簡化版 Lambda Calculus，包含表達式定義、變數替換、Beta 化簡及定理驗證。

透過 Lean，可以將計算理論中的數學規則轉換成正式的程式定義，並讓核心檢查器確認證明是否成立。
