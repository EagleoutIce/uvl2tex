# uvl2tex

Draw feature diagrams from [UVL](https://uvl-ecosystem.org/) models in LaTeX; whole, in part, or step by step.

```latex
\usepackage{uvl2tex}

\uvlload{s}{sandwich.uvl}
\uvlshow[legend]{s}
\uvlshow[root=Sauce, groups=half circle]{s}
```

`l3build doc` builds the manual and `l3build check` runs the tests; clone with `--recurse-submodules`.
License: [LPPL 1.3c](LICENSE).
