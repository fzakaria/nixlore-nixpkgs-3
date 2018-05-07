From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: remove darwin patch
Date: Mon, 07 May 2018 18:40:10 +0000
Message-ID: <40137.c387162021@nixpkgs.nixlore.dev>
In-Reply-To: <40137@nixpkgs.nixlore.dev>
References: <40137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40137#issuecomment-387162021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40137&attempt_id=4638c009-5015-49b5-994a-d5e2d91d986a)

Attempted: mbedtls

Partial log (click to expand)
```
test_suite_xtea ................................................... PASS
------------------------------------------------------------------------
PASSED (60 suites, 6533 tests run)
installing
install flags: install SHELL=/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash SHARED=1 DLEXT=dylib DESTDIR=\$\{out\}
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/97cwgc65s2n58bcb5x40hzkarla048hd-mbedtls-2.9.0/lib  /nix/store/97cwgc65s2n58bcb5x40hzkarla048hd-mbedtls-2.9.0/bin
patching script interpreter paths in /nix/store/97cwgc65s2n58bcb5x40hzkarla048hd-mbedtls-2.9.0
/nix/store/97cwgc65s2n58bcb5x40hzkarla048hd-mbedtls-2.9.0
```
