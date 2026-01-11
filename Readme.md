# Lean Survey

基本的なことを調べてまとめている.


## Lean InfoVIew
- 証明の状態を可視化できるもの.
  - VSCodeの拡張機能として提供されている.
  - VSCodeで選択している行に基づき表示する.
    - その行時点でのゴール
    - tactic実行後の結果


関数の定義
- 型推論をさせながらやっているが、型を特定できない場合はその型を暗黙引数として使う
- 型とは限らず、自動で推論させたい引数を暗黙引数と言っている.
```lean
def compose {α β γ : Type} -- α, β, γ は暗黙引数,{...}で囲む,()でも一応囲める.それ以前にα、β,γが定義されていたら動作する.
  (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)
```
- つまり型が推論できる限りいくらでも省略できる.
```
def double (x)  := -- x + 1からxはNatと推論され、それが返り値なんでのNatであることも推論されているため、省略可能
    x + 1
```


# Local Definition
(要は略記)

let y := 2 + 2; y*y


## 一旦のゴール
- 文法に慣れて、いつでも使おうと思えば使える状態にしておくこと.
  - そのために基本的な考え方をまとめつつ、解けるようにする.

https://aconite-ac.github.io/theorem_proving_in_lean4_ja/axioms_and_computation.html

これを読んで理解したことをまとめたい.

書きたい内容
## Leanの型推論と文法
## Leanの定理証明方法
## LeanでGalois Theoryを解く


- 基本的には型を定義し、関数を使って計算するっていう意味では特に変わらない.
  - ただし、型推論について強い
  - 定理証明のためにProp、Theorem等の型がある.
    -  その中に証明をかける.

https://github.com/yuma-mizuno/lean-math-workshop/tree/master
