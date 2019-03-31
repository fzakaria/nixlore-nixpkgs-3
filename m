From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide a texlive collection with everything needed by sphinx
Date: Sun, 31 Mar 2019 07:16:44 +0000
Message-ID: <58571.c478318182@nixpkgs.nixlore.dev>
In-Reply-To: <58571@nixpkgs.nixlore.dev>
References: <58571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58571#issuecomment-478318182
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latex output of sphinx can be extended [1] with arbitrary packages, so this is not going to cover the most general case. Ideally the list of packages would need to be sourced not from a trial and error, but from the source code or from the documentation (maybe [2]) to be more maintainable.

[1] http://www.sphinx-doc.org/en/master/latex.html
[2] https://www.sphinx-doc.org/en/master/usage/builders/index.html#sphinx.builders.latex.LaTeXBuilder
