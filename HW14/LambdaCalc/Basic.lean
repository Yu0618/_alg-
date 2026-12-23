
namespace LambdaCalc

-- 定義 Lambda Calculus 表達式
inductive Expr where
  | var : String → Expr
  | lam : String → Expr → Expr
  | app : Expr → Expr → Expr
  deriving Repr, DecidableEq

open Expr

-- 變數替換
def subst (x : String) (replacement : Expr) : Expr → Expr
  | var y =>
      if y == x then replacement else var y

  | lam y body =>
      if y == x then
        lam y body
      else
        lam y (subst x replacement body)

  | app fn arg =>
      app (subst x replacement fn)
          (subst x replacement arg)

-- 一次 Beta 化簡
def betaOnce : Expr → Option Expr
  | app (lam x body) arg =>
      some (subst x arg body)
  | _ => none

-- 限制步數的化簡器
def evaluate : Nat → Expr → Expr
  | 0, term => term
  | fuel + 1, term =>
      match betaOnce term with
      | some next => evaluate fuel next
      | none => term

-- 恆等函數 λx.x
def identity : Expr :=
  lam "x" (var "x")

-- 常數函數 λx.λy.x
def constant : Expr :=
  lam "x" (lam "y" (var "x"))

-- 恆等函數套用 y
def identityApplied : Expr :=
  app identity (var "y")

-- 證明恆等函數的 Beta 化簡
theorem identity_beta :
    betaOnce identityApplied =
    some (var "y") := by
  rfl

-- 證明 evaluator 的執行結果
theorem identity_evaluates :
    evaluate 1 identityApplied =
    var "y" := by
  rfl

-- 證明變數遮蔽
theorem subst_shadowing
    (x : String)
    (body : Expr)
    (replacement : Expr) :
    subst x replacement (lam x body) =
    lam x body := by
  simp [subst]

-- 常數函數套用 y
def constantApplied : Expr :=
  app constant (var "y")

-- 證明常數函數的 Beta 化簡
theorem constant_beta :
    betaOnce constantApplied =
    some (lam "y" (var "y")) := by
  rfl

end LambdaCalc
