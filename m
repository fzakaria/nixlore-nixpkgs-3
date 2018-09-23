From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix build on aarch64-linux
Date: Sun, 23 Sep 2018 21:45:20 +0000
Message-ID: <47209.c423850286@nixpkgs.nixlore.dev>
In-Reply-To: <47209@nixpkgs.nixlore.dev>
References: <47209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47209#issuecomment-423850286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47209&attempt_id=ef490db8-cec6-4264-bfd0-63da00f1caeb)

Attempted: hdf4

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/h87ndq9vza6myjk1zlhwi2kcmhsq5ipw-hdf-4.2.14-dev
checking for references to /build in /nix/store/h87ndq9vza6myjk1zlhwi2kcmhsq5ipw-hdf-4.2.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/1xy070lnjndvyr43i1hcvdbhrc52d8qn-hdf-4.2.14
shrinking /nix/store/1xy070lnjndvyr43i1hcvdbhrc52d8qn-hdf-4.2.14/lib/libhdf.so.4.2.14
shrinking /nix/store/1xy070lnjndvyr43i1hcvdbhrc52d8qn-hdf-4.2.14/lib/libmfhdf.so.4.2.14
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1xy070lnjndvyr43i1hcvdbhrc52d8qn-hdf-4.2.14/lib
patching script interpreter paths in /nix/store/1xy070lnjndvyr43i1hcvdbhrc52d8qn-hdf-4.2.14
checking for references to /build in /nix/store/1xy070lnjndvyr43i1hcvdbhrc52d8qn-hdf-4.2.14...
/nix/store/829183d08c6dkkl35sqv8wybdrjqflpk-hdf-4.2.14-bin
```
