From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 11.3.1 -> 11.3.2
Date: Mon, 19 Nov 2018 07:42:44 +0000
Message-ID: <50680.c439798942@nixpkgs.nixlore.dev>
In-Reply-To: <50680@nixpkgs.nixlore.dev>
References: <50680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50680#issuecomment-439798942
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50680&attempt_id=d3070fc7-b4c6-4cd4-9b3c-a7323d8527d3)

Attempted: ntl

Partial log (click to expand)
```
libtool: install: cp -p .libs/libntl.lai /nix/store/ihr95n1f506qp9a45i0gr5jp921kfjaz-ntl-11.3.2/lib/libntl.la
libtool: install: cp -p .libs/libntl.a /nix/store/ihr95n1f506qp9a45i0gr5jp921kfjaz-ntl-11.3.2/lib/libntl.a
libtool: install: chmod 644 /nix/store/ihr95n1f506qp9a45i0gr5jp921kfjaz-ntl-11.3.2/lib/libntl.a
libtool: install: ranlib /nix/store/ihr95n1f506qp9a45i0gr5jp921kfjaz-ntl-11.3.2/lib/libntl.a
ranlib: file: /nix/store/ihr95n1f506qp9a45i0gr5jp921kfjaz-ntl-11.3.2/lib/libntl.a(pd_FFT.o) has no symbols
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ihr95n1f506qp9a45i0gr5jp921kfjaz-ntl-11.3.2/lib
patching script interpreter paths in /nix/store/ihr95n1f506qp9a45i0gr5jp921kfjaz-ntl-11.3.2
/nix/store/ihr95n1f506qp9a45i0gr5jp921kfjaz-ntl-11.3.2
```
