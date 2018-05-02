From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnftnl: 1.0.9 -> 1.1.0
Date: Wed, 02 May 2018 20:47:37 +0000
Message-ID: <39880.c386115773@nixpkgs.nixlore.dev>
In-Reply-To: <39880@nixpkgs.nixlore.dev>
References: <39880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39880#issuecomment-386115773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39880&attempt_id=e7cfb3fb-425e-4375-ab7e-bd4c5ba89ff8)

Attempted: libnftnl

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libnftnl-1.1.0'
make[1]: Leaving directory '/build/libnftnl-1.1.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/syjbfnws1c6lb2ki3zyj4dmdh3nvi6zh-libnftnl-1.1.0
shrinking /nix/store/syjbfnws1c6lb2ki3zyj4dmdh3nvi6zh-libnftnl-1.1.0/lib/libnftnl.so.7.2.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/syjbfnws1c6lb2ki3zyj4dmdh3nvi6zh-libnftnl-1.1.0/lib
patching script interpreter paths in /nix/store/syjbfnws1c6lb2ki3zyj4dmdh3nvi6zh-libnftnl-1.1.0
checking for references to /build in /nix/store/syjbfnws1c6lb2ki3zyj4dmdh3nvi6zh-libnftnl-1.1.0...
/nix/store/syjbfnws1c6lb2ki3zyj4dmdh3nvi6zh-libnftnl-1.1.0
```
