From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi: 1.4.2 -> 1.5.0
Date: Sat, 10 Feb 2018 10:20:14 +0000
Message-ID: <34519.c364641333@nixpkgs.nixlore.dev>
In-Reply-To: <34519@nixpkgs.nixlore.dev>
References: <34519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34519#issuecomment-364641333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34519&attempt_id=8e0f502a-726b-4c94-85a2-7baa70f0dacd)

Partial log (click to expand)
```
  "_strchrnul", referenced from:
      _combi_mode_result in rofi-combi.o
      _combi_preprocess_input in rofi-combi.o
ld: symbol(s) not found for architecture x86_64
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:2091: rofi] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-rofi-1.5.0.drv-0/rofi-1.5.0'
make: *** [Makefile:1694: all] Error 2
builder for '/nix/store/gcnyxq484vgma86hj1vnzrlgvxxza102-rofi-1.5.0.drv' failed with exit code 2
error: build of '/nix/store/gcnyxq484vgma86hj1vnzrlgvxxza102-rofi-1.5.0.drv' failed
```
