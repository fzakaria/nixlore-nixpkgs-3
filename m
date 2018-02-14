From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi: 1.4.2 -> 1.5.0
Date: Wed, 14 Feb 2018 18:48:20 +0000
Message-ID: <34519.c365706199@nixpkgs.nixlore.dev>
In-Reply-To: <34519@nixpkgs.nixlore.dev>
References: <34519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34519#issuecomment-365706199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34519&attempt_id=998319cd-46bd-41b8-95b4-607dffebbf7a)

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
builder for '/nix/store/4asvwsavsfvrndc7bdpzk4va650613k6-rofi-1.5.0.drv' failed with exit code 2
error: build of '/nix/store/4asvwsavsfvrndc7bdpzk4va650613k6-rofi-1.5.0.drv' failed
```
