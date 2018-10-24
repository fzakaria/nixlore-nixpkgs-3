From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 11.3.0 -> 11.3.1
Date: Wed, 24 Oct 2018 13:49:06 +0000
Message-ID: <49008.c432663947@nixpkgs.nixlore.dev>
In-Reply-To: <49008@nixpkgs.nixlore.dev>
References: <49008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49008#issuecomment-432663947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49008&attempt_id=9cdd2e29-a863-4132-b93b-503e8c807289)

Attempted: ntl

Partial log (click to expand)
```
libtool: install: cp -p .libs/libntl.lai /nix/store/44pvhx23fnd2lnak4a5j4wr4g9dnh19y-ntl-11.3.1/lib/libntl.la
libtool: install: cp -p .libs/libntl.a /nix/store/44pvhx23fnd2lnak4a5j4wr4g9dnh19y-ntl-11.3.1/lib/libntl.a
libtool: install: chmod 644 /nix/store/44pvhx23fnd2lnak4a5j4wr4g9dnh19y-ntl-11.3.1/lib/libntl.a
libtool: install: ranlib /nix/store/44pvhx23fnd2lnak4a5j4wr4g9dnh19y-ntl-11.3.1/lib/libntl.a
ranlib: file: /nix/store/44pvhx23fnd2lnak4a5j4wr4g9dnh19y-ntl-11.3.1/lib/libntl.a(pd_FFT.o) has no symbols
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/44pvhx23fnd2lnak4a5j4wr4g9dnh19y-ntl-11.3.1/lib
patching script interpreter paths in /nix/store/44pvhx23fnd2lnak4a5j4wr4g9dnh19y-ntl-11.3.1
/nix/store/44pvhx23fnd2lnak4a5j4wr4g9dnh19y-ntl-11.3.1
```
