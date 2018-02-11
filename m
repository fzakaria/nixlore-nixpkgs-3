From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Xjump: init at 2.9.3
Date: Sun, 11 Feb 2018 17:46:34 +0000
Message-ID: <34706.c364771358@nixpkgs.nixlore.dev>
In-Reply-To: <34706@nixpkgs.nixlore.dev>
References: <34706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34706#issuecomment-364771358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34706&attempt_id=ef51af1d-4da3-45a3-9cd0-b62860a4df77)

Partial log (click to expand)
```
      _main in main.o
  "_setresuid", referenced from:
      _main in main.o
ld: symbol(s) not found for architecture x86_64
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:469: xjump] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-xjump-2.9.3.drv-0/source'
make: *** [Makefile:372: all] Error 2
builder for '/nix/store/wi2s7ji9rj0n5i6133xl7mka5977frb7-xjump-2.9.3.drv' failed with exit code 2
error: build of '/nix/store/wi2s7ji9rj0n5i6133xl7mka5977frb7-xjump-2.9.3.drv' failed
```
