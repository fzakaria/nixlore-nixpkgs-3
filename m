From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diff-pdf: init at 2017-12-30.
Date: Tue, 06 Feb 2018 18:33:46 +0000
Message-ID: <34674.c363520199@nixpkgs.nixlore.dev>
In-Reply-To: <34674@nixpkgs.nixlore.dev>
References: <34674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34674#issuecomment-363520199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34674&attempt_id=1c584d50-51ff-4ecb-8f3c-632a36bc7cc2)

Partial log (click to expand)
```
build flags: SHELL=/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash
  CXX      diff_pdf-diff-pdf.o
  CXX      diff_pdf-bmpviewer.o
  CXX      diff_pdf-gutter.o
  CXXLD    diff-pdf
ld: framework not found Cocoa
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:413: diff-pdf] Error 1
builder for '/nix/store/00q5awz9kigwqykqh2dxs5gfbky0y7nd-diff-pdf-2017-12-30.drv' failed with exit code 2
error: build of '/nix/store/00q5awz9kigwqykqh2dxs5gfbky0y7nd-diff-pdf-2017-12-30.drv' failed
```
