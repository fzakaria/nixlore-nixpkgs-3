From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Thu, 04 Oct 2018 03:37:45 +0000
Message-ID: <45744.c426874779@nixpkgs.nixlore.dev>
In-Reply-To: <45744@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#issuecomment-426874779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45744&attempt_id=17a29a55-67ab-4848-a790-36f7343d2916)

Attempted: stdenv

Partial log (click to expand)
```
make[1]: Leaving directory '/build/patch-2.7.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gqa0hpnpjlx0ipq27hrdd4f52d6laq2s-patch-2.7.6
shrinking /nix/store/gqa0hpnpjlx0ipq27hrdd4f52d6laq2s-patch-2.7.6/bin/patch
gzipping man pages under /nix/store/gqa0hpnpjlx0ipq27hrdd4f52d6laq2s-patch-2.7.6/share/man/
strip is /nix/store/n9acaakxahkv1q3av11l93p7rgd4xqsf-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/gqa0hpnpjlx0ipq27hrdd4f52d6laq2s-patch-2.7.6/bin
checking for references to /build in /nix/store/gqa0hpnpjlx0ipq27hrdd4f52d6laq2s-patch-2.7.6...
building '/nix/store/kwxdilkbwfln408rgsznsbgi6jishgm2-stdenv-linux.drv'...
/nix/store/w0i392gv0d880d2nzj1v99xal7dl3kzn-stdenv-linux
```
