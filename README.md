# uvl2tex

[![made-with-latex](https://img.shields.io/badge/Made%20with-LaTeX-1f425f.svg)](https://www.latex-project.org/) [![LPPL 1.3c](https://img.shields.io/badge/License-LPPL%201.3c-yellow.svg)](https://www.latex-project.org/lppl.txt) [![PR's Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=flat)](http://makeapullrequest.com) [![CI](https://github.com/EagleoutIce/uvl2tex/actions/workflows/ci.yaml/badge.svg)](https://github.com/EagleoutIce/uvl2tex/actions/workflows/ci.yaml)

A package to draw feature diagrams from models in the [Universal Variability Language](https://github.com/Universal-Variability-Language) (UVL). See the [documentation](https://raw.githubusercontent.com/EagleoutIce/uvl2tex/gh-pages/uvl2tex-doc.pdf) for all options, queries and animations.

![The feature diagram of the code below](https://raw.githubusercontent.com/EagleoutIce/uvl2tex/gh-pages/example.png)

<details>
<summary><code>\begin{uvl}[legend, configuration={Ketchup, !Salad}]</code></summary>

```latex
\usepackage{uvl2tex}
...
\begin{uvl}[legend, configuration={Ketchup, !Salad}]
features
   Sandwich {abstract}
      mandatory
         Bread
      optional
         Cheese
         Sauce {abstract}
            alternative
               Ketchup
               Mustard
         Salad
            or
               Tomato
               Onion
constraints
   Ketchup => Cheese
   Mustard => !Onion
\end{uvl}
```

</details>

To read a model from a file and show it several times, use `\uvlload{sandwich}{sandwich.uvl}` and `\uvlshow[root=Sauce]{sandwich}`.

## Building

- `l3build doc` builds the manual, `l3build check` runs the tests.
- The manual uses [xlistings](https://github.com/EagleoutIce/xlistings) as a submodule: `git submodule update --init`.

## License

*uvl2tex* is developed by *Florian Sihler* under the [LaTeX Project Public License 1.3c](LICENSE). The development of the documentation, the fine-tuning, and the animation support (for beamer and other documents) were assisted by Claude.
