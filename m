From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.08.13.00 -> 2018.08.27.00
Date: Fri, 07 Sep 2018 05:46:38 +0000
Message-ID: <46282.c419329818@nixpkgs.nixlore.dev>
In-Reply-To: <46282@nixpkgs.nixlore.dev>
References: <46282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46282#issuecomment-419329818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46282&attempt_id=7c9e57ba-1b10-4548-9c7a-cfe41be171f7)

Attempted: folly

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s51zxa15rw4kymhyc8frbizbdbvzzdc8-folly-2018.08.27.00
shrinking /nix/store/s51zxa15rw4kymhyc8frbizbdbvzzdc8-folly-2018.08.27.00/lib/libfollybenchmark.so.57.0.0
shrinking /nix/store/s51zxa15rw4kymhyc8frbizbdbvzzdc8-folly-2018.08.27.00/lib/libfollyinit.so.57.0.0
shrinking /nix/store/s51zxa15rw4kymhyc8frbizbdbvzzdc8-folly-2018.08.27.00/lib/libfolly.so.57.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s51zxa15rw4kymhyc8frbizbdbvzzdc8-folly-2018.08.27.00/lib
patching script interpreter paths in /nix/store/s51zxa15rw4kymhyc8frbizbdbvzzdc8-folly-2018.08.27.00
checking for references to /build in /nix/store/s51zxa15rw4kymhyc8frbizbdbvzzdc8-folly-2018.08.27.00...
/nix/store/s51zxa15rw4kymhyc8frbizbdbvzzdc8-folly-2018.08.27.00
```
