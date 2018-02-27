From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpipeline: 1.4.1 -> 1.5.0
Date: Tue, 27 Feb 2018 15:01:20 +0000
Message-ID: <35795.c368906710@nixpkgs.nixlore.dev>
In-Reply-To: <35795@nixpkgs.nixlore.dev>
References: <35795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35795#issuecomment-368906710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35795&attempt_id=05af687b-5c7d-4f9a-b538-1ba38b72569d)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libpipeline-1.5.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7s9a4cwwva04cfhkk4hlzy23zs54944b-libpipeline-1.5.0
shrinking /nix/store/7s9a4cwwva04cfhkk4hlzy23zs54944b-libpipeline-1.5.0/lib/libpipeline.so.1.5.0
gzipping man pages under /nix/store/7s9a4cwwva04cfhkk4hlzy23zs54944b-libpipeline-1.5.0/share/man/
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7s9a4cwwva04cfhkk4hlzy23zs54944b-libpipeline-1.5.0/lib
patching script interpreter paths in /nix/store/7s9a4cwwva04cfhkk4hlzy23zs54944b-libpipeline-1.5.0
checking for references to /build in /nix/store/7s9a4cwwva04cfhkk4hlzy23zs54944b-libpipeline-1.5.0...
/nix/store/7s9a4cwwva04cfhkk4hlzy23zs54944b-libpipeline-1.5.0
```
