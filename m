From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.7.1 -> 2.8.0
Date: Sat, 31 Mar 2018 08:59:49 +0000
Message-ID: <38194.c377678268@nixpkgs.nixlore.dev>
In-Reply-To: <38194@nixpkgs.nixlore.dev>
References: <38194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38194#issuecomment-377678268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38194&attempt_id=987d4ef9-5273-4cea-af03-f20b947e7d12)

Attempted: mbedtls

Partial log (click to expand)
```
test_suite_xtea ................................................... PASS
------------------------------------------------------------------------
PASSED (60 suites, 6483 tests run)
installing
install flags: install SHELL=/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash SHARED=1 DLEXT=dylib DESTDIR=\$\{out\}
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gpsnxcw8hlrdfdnnngkk6qspirg3z00g-mbedtls-2.8.0/lib  /nix/store/gpsnxcw8hlrdfdnnngkk6qspirg3z00g-mbedtls-2.8.0/bin
patching script interpreter paths in /nix/store/gpsnxcw8hlrdfdnnngkk6qspirg3z00g-mbedtls-2.8.0
/nix/store/gpsnxcw8hlrdfdnnngkk6qspirg3z00g-mbedtls-2.8.0
```
