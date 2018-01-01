From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: pdf-tools binary server no longer installed
Date: Mon, 01 Jan 2018 21:44:42 +0000
Message-ID: <28468.c354679389@nixpkgs.nixlore.dev>
In-Reply-To: <28468@nixpkgs.nixlore.dev>
References: <28468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28468#issuecomment-354679389
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Below are the contents of my directory. I'm wondering why the `Makefile` is packaged. Is the server binary supposed to be compiled by the user?

```
./share
./share/emacs
./share/emacs/site-lisp
./share/emacs/site-lisp/elpa
./share/emacs/site-lisp/elpa/pdf-tools-0.80
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-history.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-misc.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/Makefile
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/synctex_parser_utils.c
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/autogen.sh
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/synctex_parser.h
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/synctex_parser_readme.txt
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/synctex_parser_local.h
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/epdfinfo.h
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/synctex_parser_version.txt
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/Makefile.am
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/synctex_parser_utils.h
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/poppler-hack.cc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/.gitignore
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/epdfinfo.c
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/configure.ac
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/poppler-versions
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/m4
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/m4/ax_check_compile_flag.m4
./share/emacs/site-lisp/elpa/pdf-tools-0.80/build/server/synctex_parser.c
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-info.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-annot.elc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-dev.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-links.elc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-sync.elc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-view.elc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-view.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-virtual.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-tools-pkg.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-cache.elc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-links.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-tools.elc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-util.elc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-outline.elc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-info.elc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-occur.elc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-isearch.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-util.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-annot.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-dev.elc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-occur.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-misc.elc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-tools.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-tools-autoloads.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-outline.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-sync.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/README
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-cache.el
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-virtual.elc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-isearch.elc
./share/emacs/site-lisp/elpa/pdf-tools-0.80/pdf-history.elc
./nix-support
./nix-support/propagated-user-env-packages
./nix-support/setup-hook
./nix-support/propagated-build-inputs
```
