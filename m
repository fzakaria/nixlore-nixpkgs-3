From: "rowhit" <rowhit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Build Failure]: Unable to build in texlive from scratch to a custom NIX_STORE
Date: Sat, 22 Sep 2018 01:15:41 +0000
Message-ID: <47157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47157
X-GitHub-Login: rowhit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
- Unable to build **texlive** when trying to build to a custom NIX_STORE.

### Steps to reproduce
nix-env -f '<nixpkgs>' -iA texlive

## Technical details
configure: ** PCRE (Headers)
checking pcre.h usability... yes
checking pcre.h presence... yes
checking for pcre.h... yes
configure: ** PCRE (Functions)
checking for library containing pcre_compile... no
configure: error: cannot find PCRE library
make[1]: Entering directory '/tmp/nix-build-clisp-2.49.drv-0/clisp-2.49/builddir/pcre'
make[1]: *** No rule to make target 'clisp-module'.  Stop.
make[1]: Leaving directory '/tmp/nix-build-clisp-2.49.drv-0/clisp-2.49/builddir/pcre'
make: *** [Makefile:2597: pcre] Error 2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47157
