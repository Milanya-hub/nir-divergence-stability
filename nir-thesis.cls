% MIT License
%
% Copyright (c) 2022 Vitaly Afanasyev
%
% Permission is hereby granted, free of charge, to any person obtaining a copy
% of this software and associated documentation files (the "Software"), to deal
% in the Software without restriction, including without limitation the rights
% to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
% copies of the Software, and to permit persons to whom the Software is
% furnished to do so, subject to the following conditions:
%
% The above copyright notice and this permission notice shall be included in all
% copies or substantial portions of the Software.
%
% THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
% IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
% FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
% AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
% LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
% OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
% SOFTWARE.


\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{nir-thesis}

\LoadClass[a4paper,12pt]{article}

\RequirePackage{geometry}
\RequirePackage{fancyhdr}
\RequirePackage{setspace}
\RequirePackage{titlesec}
\RequirePackage{cmap}
\RequirePackage[T2A]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage{indentfirst}
\RequirePackage[titles]{tocloft}
\RequirePackage[main=russian,english]{babel}
\RequirePackage{csquotes}
\RequirePackage[
    parentracker=true,
    backend=biber,
    bibstyle=gost-numeric,
    citestyle=gost-numeric,
    hyperref=true,
    bibencoding=utf8,
    language=auto,
    autolang=other,
    defernumbers=true,
    doi=false,
    eprint=false,
    isbn=false,
    dashed=false,
    url=false
]{biblatex}
\RequirePackage[unicode]{hyperref}

\hypersetup{
    colorlinks,
    citecolor=black,
    filecolor=black,
    linkcolor=black,
    urlcolor=black,
    unicode=true
}

\parindent=12.5mm
\geometry{left=30mm, right=15mm, top=20mm, bottom=20mm, headheight=20mm}
\onehalfspacing

\renewcommand{\cftsecpresnum}{Глава }
\newlength\mylength
\settowidth\mylength{\cftsecpresnum}
\addtolength\cftsecnumwidth{\mylength}
\titleformat{\section}[block]{\Large\bfseries\filcenter}{Глава \thesection.}{0mm}{~}
\titleformat{\subsection}{\normalfont\large\bfseries\raggedright}{\thesubsection.}{0mm}{~}
\titleformat{\subsubsection}{\normalfont\normalsize\bfseries\raggedright}{\thesubsubsection.}{0mm}{~}
\titleformat{\paragraph}{\normalfont\normalsize\bfseries\raggedright}{\theparagraph.}{0mm}{~}

\pagestyle{fancy}
\fancyhf{}
\fancyfoot[C]{\begin{tabular}{c}\thepage\end{tabular}}
\renewcommand\headrulewidth{0pt}
\tocloftpagestyle{fancy}
\renewcommand{\cftsecleader}{\cftdotfill{\cftdotsep}}
