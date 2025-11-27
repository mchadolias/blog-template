# 📝 Personal Blog LaTeX Template

A modern, professional LaTeX template designed for technical blogging with excellent support for mathematics, code listings, and scientific content.

## 🚀 Features

- **Modern Typography**: Clean fonts with proper spacing and readability
- **Mathematics Ready**: Comprehensive support for equations, physics notation, and mathematical typesetting
- **Code Highlighting**: Syntax highlighting for Python, C++, Julia, and more
- **Custom Environments**: Beautiful boxes for insights, warnings, theorems, and examples
- **Professional Layout**: Optimized page geometry and header/footer design
- **Physics Package**: Built-in support for physics notation (`\grad`, `\divergence`, `\curl`, etc.)
- **SI Units**: Proper typesetting for scientific units and constants
- **Cross-referencing**: Smart references for sections, equations, and figures

## 📦 Quick Start

### Prerequisites

- LaTeX distribution (TeX Live, MikTeX, or MacTeX)
- `make` utility (optional, for build automation)

### Basic Usage

1. **Clone the repository**:
   ```bash
   git clone https://github.com/mchadolias/blog-template.git
   cd latex-blog-template
   ```

2. **Compile the template**:
   ```bash
   make          # Full compilation
   make fast     # Quick draft compilation
   make clean    # Clean auxiliary files
   ```

3. **Or compile directly**:
   ```bash
   pdflatex blog.tex
   ```

### Using the Template

Create your blog post by modifying `blog.tex`:

```latex
\documentclass[11pt]{article}
\usepackage{styles/personal_blog}

\title{Your Blog Post Title}
\author{Your Name}
\date{\today}

\begin{document}

\maketitle

\begin{abstract}
Your engaging summary here...
\end{abstract}

\section{Introduction}
Start writing your content...

\begin{insight}
Highlight key insights in your analysis.
\end{insight}

\section{Mathematics}
\[
\nabla \cdot \vec{E} = \frac{\rho}{\epsilon_0}
\]

\section{Code}
\begin{lstlisting}[language=Python]
import numpy as np
# Your code here
\end{lstlisting}

\end{document}
```

## 🎨 Customization

### Style File

The main style file `styles/personal_blog.sty` provides:

- **Color scheme**: Customize colors in the `COLOR SCHEME` section
- **Page layout**: Modify margins and spacing in `PAGE LAYOUT`
- **Fonts**: Change fonts in `FONT CONFIGURATION`
- **Custom commands**: Add your own commands in `CUSTOM COMMANDS`

### Available Environments

```latex
% Insight box
\begin{insight}
Your important insight...
\end{insight}

% Warning box
\begin{warningbox}
Important caution or limitation...
\end{warningbox}

% Theorem environments
\begin{theorem}
Theorem content...
\end{theorem}

\begin{definition}
Definition content...
\end{definition}

\begin{example}
Example content...
\end{example}
```

## 🧪 Testing

### Local Testing

```bash
# Full test suite
make clean && make

# Quick test
make fast
```

### Continuous Integration

The project includes GitHub Actions that automatically test compilation on every commit. Check the `.github/workflows/` directory for CI configuration.

## 📁 Project Structure

```
latex-blog-template/
├── .github/workflows/     # CI/CD configuration
├── styles/
│   └── personal_blog.sty  # Main style file
├── blog.tex              # Example blog post
├── test.tex              # Minimal test document
├── Makefile              # Build automation
└── README.md             # This file
```

## 🔧 Build System

The `Makefile` provides several useful targets:

```bash
make           # Full compilation with references
make fast      # Single-pass quick compilation
make ci        # CI-optimized test compilation
make test      # Quick test compilation
make test-all  # Comprehensive test of all documents
make watch     # Watch for changes and auto-compile
make clean     # Remove auxiliary files
make distclean # Remove all generated files
make help      # Show available commands
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Built with modern LaTeX packages
- Inspired by scientific publishing standards
- Optimized for technical and educational content
