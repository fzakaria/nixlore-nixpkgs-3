From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 17.9.0 -> 18.2.2
Date: Fri, 09 Feb 2018 21:24:58 +0000
Message-ID: <34784.c364572282@nixpkgs.nixlore.dev>
In-Reply-To: <34784@nixpkgs.nixlore.dev>
References: <34784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34784#issuecomment-364572282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34784&attempt_id=812fa97b-c7e0-44a8-ac54-0e7ba86ef23a)

Partial log (click to expand)
```
sh: -d: not found
sh: -d: not found
make[1]: Entering directory '/build/smplayer-18.2.0/src'
inputdvddirectory.ui -o .ui/ui_inputdvddirectory.h
/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash: inputdvddirectory.ui: command not found
make[1]: *** [Makefile:1810: .ui/ui_inputdvddirectory.h] Error 127
make[1]: Leaving directory '/build/smplayer-18.2.0/src'
make: *** [Makefile:28: src/smplayer] Error 2
builder for '/nix/store/bcqi1p036psi9p9nbbnzqr2knzdwiw4p-smplayer-18.2.0.drv' failed with exit code 2
error: build of '/nix/store/bcqi1p036psi9p9nbbnzqr2knzdwiw4p-smplayer-18.2.0.drv' failed
```
