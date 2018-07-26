From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.9.5 -> 2.11.0
Date: Thu, 26 Jul 2018 16:57:57 +0000
Message-ID: <44129.c408164461@nixpkgs.nixlore.dev>
In-Reply-To: <44129@nixpkgs.nixlore.dev>
References: <44129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44129#issuecomment-408164461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44129&attempt_id=b34273dd-275f-4afe-ab0e-abcc2a60413c)

Attempted: pari

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ljkbjzi4w0nlj5q8xvpnz3jbsczzgrc1-pari-2.11.0
shrinking /nix/store/ljkbjzi4w0nlj5q8xvpnz3jbsczzgrc1-pari-2.11.0/lib/libpari-gmp-tls.so.2.11.0
shrinking /nix/store/ljkbjzi4w0nlj5q8xvpnz3jbsczzgrc1-pari-2.11.0/bin/gp-2.11
gzipping man pages under /nix/store/ljkbjzi4w0nlj5q8xvpnz3jbsczzgrc1-pari-2.11.0/share/man/
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ljkbjzi4w0nlj5q8xvpnz3jbsczzgrc1-pari-2.11.0/lib  /nix/store/ljkbjzi4w0nlj5q8xvpnz3jbsczzgrc1-pari-2.11.0/bin
patching script interpreter paths in /nix/store/ljkbjzi4w0nlj5q8xvpnz3jbsczzgrc1-pari-2.11.0
/nix/store/ljkbjzi4w0nlj5q8xvpnz3jbsczzgrc1-pari-2.11.0/share/pari/misc/xgp: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/ljkbjzi4w0nlj5q8xvpnz3jbsczzgrc1-pari-2.11.0/share/pari/misc/gpflog: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ljkbjzi4w0nlj5q8xvpnz3jbsczzgrc1-pari-2.11.0...
```
