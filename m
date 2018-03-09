From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 10:42:54 +0000
Message-ID: <35581.c371778149@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371778149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=9be0f0b7-9178-486d-8396-6804cb30095e)

Partial log (click to expand)
```
no configure script, doing nothing
patching script interpreter paths in /nix/store/n4l8yhmbhh25rbbnwsg4nap1g4zc2ajc-lua5.1-std.normalize-2.0.1
installing
post-installation fixup
cannot build derivation '/nix/store/nfg9zngjmhvggk60ssaqgccz7b9gl28x-lua5.1-posix-34.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bq7id3q6cdyj2dj059sn0vh76dc8c0ya-lua5.1-posix-34.0.4.drv': 1 dependencies couldn't be built
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/zm0fwawjzqxhw37w4syigwz2g687m8z8-lua5.2-std.normalize-2.0.1
cannot build derivation '/nix/store/92m51g0pp0zwml1i9vwj0bywmj9xapjy-lua5.2-posix-34.0.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/92m51g0pp0zwml1i9vwj0bywmj9xapjy-lua5.2-posix-34.0.4.drv', '/nix/store/axpf1ka4zygafmw26gwm8ml5xnbvlqcs-lua5.1-bit32-5.3.0.drv', '/nix/store/bq7id3q6cdyj2dj059sn0vh76dc8c0ya-lua5.1-posix-34.0.4.drv', '/nix/store/fzy8qwxi5p892na23f76ddz5l2l7l31s-lua5.2-bit32-5.3.0.drv', '/nix/store/h4bd8f637hmg8ckx5lxd6pczpvcdpfr8-lua5.1-bit32-5.3.0.drv', '/nix/store/nfg9zngjmhvggk60ssaqgccz7b9gl28x-lua5.1-posix-34.0.4.drv' failed
```
