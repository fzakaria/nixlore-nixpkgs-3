From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-blosc: 1.14.3 -> 1.14.4
Date: Thu, 09 Aug 2018 02:35:51 +0000
Message-ID: <44796.c411617693@nixpkgs.nixlore.dev>
In-Reply-To: <44796@nixpkgs.nixlore.dev>
References: <44796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44796#issuecomment-411617693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44796&attempt_id=d4111afc-f1c4-47d7-848d-63453ab45895)

Attempted: c-blosc

Partial log (click to expand)
```
-- Installing: /nix/store/rhdvgfpyy2rfpq1li479msj4bx0mlq2n-c-blosc-1.14.4/include/blosc-export.h
-- Installing: /nix/store/rhdvgfpyy2rfpq1li479msj4bx0mlq2n-c-blosc-1.14.4/lib/libblosc.1.14.4.dylib
-- Installing: /nix/store/rhdvgfpyy2rfpq1li479msj4bx0mlq2n-c-blosc-1.14.4/lib/libblosc.1.dylib
-- Installing: /nix/store/rhdvgfpyy2rfpq1li479msj4bx0mlq2n-c-blosc-1.14.4/lib/libblosc.dylib
-- Installing: /nix/store/rhdvgfpyy2rfpq1li479msj4bx0mlq2n-c-blosc-1.14.4/lib/libblosc.a
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rhdvgfpyy2rfpq1li479msj4bx0mlq2n-c-blosc-1.14.4/lib
patching script interpreter paths in /nix/store/rhdvgfpyy2rfpq1li479msj4bx0mlq2n-c-blosc-1.14.4
/nix/store/rhdvgfpyy2rfpq1li479msj4bx0mlq2n-c-blosc-1.14.4
```
