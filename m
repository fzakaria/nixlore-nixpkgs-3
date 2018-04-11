From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bepasty: make it a package again
Date: Wed, 11 Apr 2018 16:06:39 +0000
Message-ID: <38300.c380507490@nixpkgs.nixlore.dev>
In-Reply-To: <38300@nixpkgs.nixlore.dev>
References: <38300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38300#issuecomment-380507490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38300&attempt_id=83f117e5-a6a7-476c-a05c-df1c1584861a)

Attempted: bepasty

Partial log (click to expand)
```
   Compiling backtrace v0.3.5
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/0p4h4m63ki245n14vpk2xihn23lq1a4a-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/apcj2slll2axzpsnpyw7qxq0mymqdhly-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1frdm3sp5axcs2jvp4sq401r2jn02pcb-geckodriver-unstable-2018-02-24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/plax67aadgskxwwwpz3insljlgs9siwl-python2.7-selenium-3.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6wxgshd9a0z52w8imgqpsv18sm3krqdy-python2.7-bepasty-0.4.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6wxgshd9a0z52w8imgqpsv18sm3krqdy-python2.7-bepasty-0.4.0.drv' failed
```
