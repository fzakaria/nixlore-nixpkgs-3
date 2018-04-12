From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.3 -> 1.0.4
Date: Thu, 12 Apr 2018 19:12:40 +0000
Message-ID: <38861.c380914180@nixpkgs.nixlore.dev>
In-Reply-To: <38861@nixpkgs.nixlore.dev>
References: <38861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38861#issuecomment-380914180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38861&attempt_id=be1ded53-493f-4013-b0b9-c4b5c5118326)

Attempted: brotli

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/sqiq3hdsk0vc2xjmxjl4x4m2ks3vlzzp-libarchive-3.3.2-lib
checking for references to /build in /nix/store/sqiq3hdsk0vc2xjmxjl4x4m2ks3vlzzp-libarchive-3.3.2-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/97zznxyjin3c54qi0hx9w3b366vbhcqi-libarchive-3.3.2-dev
strip is /nix/store/n5ri5jybi22icd1800r5xziyysrpary5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/97zznxyjin3c54qi0hx9w3b366vbhcqi-libarchive-3.3.2-dev/lib
patching script interpreter paths in /nix/store/97zznxyjin3c54qi0hx9w3b366vbhcqi-libarchive-3.3.2-dev
checking for references to /build in /nix/store/97zznxyjin3c54qi0hx9w3b366vbhcqi-libarchive-3.3.2-dev...
cannot build derivation '/nix/store/hghw0yrylnb1llkva7q5dwikfi8hrgvx-cmake-3.10.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/53kw5ji5sq8k4amd2j8bdz6nxap3qklm-brotli-1.0.4.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/53kw5ji5sq8k4amd2j8bdz6nxap3qklm-brotli-1.0.4.drv' failed
```
