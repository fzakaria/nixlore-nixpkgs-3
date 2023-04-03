From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prune unused/unneeded/old versions of llvm
Date: Mon, 03 Apr 2023 10:36:18 +0000
Message-ID: <44372.c1494081686@nixpkgs.nixlore.dev>
In-Reply-To: <44372@nixpkgs.nixlore.dev>
References: <44372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44372#issuecomment-1494081686
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*LLVM5*:

- [x] Cling: interactive C++ interpreter https://github.com/NixOS/nixpkgs/pull/202114
- [x] Mozart: Implementation of the Oz programming language: https://github.com/NixOS/nixpkgs/pull/224639
- [x] python39Packages.llvmlite: older versions of the Python package

*LLVM6*

- [x] emacs in `withMacports = true;`: @NixOS/emacs could you enlighten us?
- [x] python39Packages.llvmlite: older versions of the Python package

*LLVM7*

- [x] mrustc: needs update; latest version uses LLVM 12
- [ ] ghc884: @NixOS/haskell do we need this attr?
