From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHCJS 7.10
Date: Mon, 02 Apr 2018 19:27:18 +0000
Message-ID: <38314.c378018465@nixpkgs.nixlore.dev>
In-Reply-To: <38314@nixpkgs.nixlore.dev>
References: <38314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38314#issuecomment-378018465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38314&attempt_id=d6593553-133f-4119-b43e-5a2f49fbf2f5)

Attempted: haskell.compiler.ghcjs

Partial log (click to expand)
```
/nix/store/ffmg42gvar5iq0mkwh9dig29agbzlfzc-kan-extensions-5.1/lib/ghc-7.10.3/package.conf.d/kan-extensions-5.1.conf
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ffmg42gvar5iq0mkwh9dig29agbzlfzc-kan-extensions-5.1/lib
patching script interpreter paths in /nix/store/ffmg42gvar5iq0mkwh9dig29agbzlfzc-kan-extensions-5.1
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/llxldrfsddl3cwvzvj7s4if9brj2svwi-kan-extensions-5.1-doc
cannot build derivation '/nix/store/0546hkk3450yn4h07xdv5k8ixlzi5fyc-lens-4.16.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j3ddmwybr3hdykq7mjp5d98kvv1rlzqz-ghcjs-0.2.0.drv': 9 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/j3ddmwybr3hdykq7mjp5d98kvv1rlzqz-ghcjs-0.2.0.drv' failed
```
