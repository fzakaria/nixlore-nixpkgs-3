From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX fonts not found
Date: Tue, 09 Apr 2019 16:39:00 +0000
Message-ID: <38562.c481328347@nixpkgs.nixlore.dev>
In-Reply-To: <38562@nixpkgs.nixlore.dev>
References: <38562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38562#issuecomment-481328347
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can somebody provide minimal steps to reproduce?

I try:
1. Have `texlive.combined.scheme-full` installed using nix-env from the master branch of nixpkgs
2. Go to https://www.overleaf.com/latex/templates/template-for-submissions-to-international-journal-of-quantum-chemistry/pfnzxpxtmhyt , click "View source", copy that to test.tex
3. wget https://raw.githubusercontent.com/P1xt/gamedev-notes/master/wiley-article.cls
4. pdflatex test.tex

It compiles, I get a document.
