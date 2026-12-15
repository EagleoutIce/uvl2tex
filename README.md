# uvl2tex

[![made-with-latex](https://img.shields.io/badge/Made%20with-LaTeX-1f425f.svg)](https://www.latex-project.org/) [![LPPL 1.3c](https://img.shields.io/badge/License-LPPL%201.3c-yellow.svg)](https://www.latex-project.org/lppl.txt) [![PR's Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=flat)](http://makeapullrequest.com)

A package to draw feature diagrams from models in the [Universal Variability Language](https://github.com/Universal-Variability-Language) (UVL):

```latex
\usepackage{uvl2tex}
...
\uvlload{sandwich}{sandwich.uvl}
\uvlshow[legend]{sandwich}
\uvlshow[root=Sauce, configuration={Ketchup}]{sandwich}
```

You can also write the model directly into the `uvl` environment. `uvl2tex-doc.tex` is the manual.

## Building

- `l3build doc` builds the manual, `l3build check` runs the tests.
- The manual uses [xlistings](https://github.com/EagleoutIce/xlistings) as a submodule: `git submodule update --init`.

## License

*uvl2tex* is developed by *Florian Sihler* under the [LaTeX Project Public License 1.3c](LICENSE). The development of the documentation, the fine-tuning, and the animation support (for beamer and other documents) were assisted by Claude.
