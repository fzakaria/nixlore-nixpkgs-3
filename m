From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchelf: 0.10-pre-20180108 -> 0.10-pre-20180509, minor touchup
Date: Tue, 21 Aug 2018 22:38:42 +0000
Message-ID: <45449.c414844165@nixpkgs.nixlore.dev>
In-Reply-To: <45449@nixpkgs.nixlore.dev>
References: <45449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45449#issuecomment-414844165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45449&attempt_id=61dc0e5e-da23-4c23-acc7-578359a0eb7a)

Attempted: patchelfUnstable

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/75s48viz7qw1k0flrz4raa3xdgf2ziq8-patchelf-0.10-pre-20180509
shrinking /nix/store/75s48viz7qw1k0flrz4raa3xdgf2ziq8-patchelf-0.10-pre-20180509/bin/patchelf
gzipping man pages under /nix/store/75s48viz7qw1k0flrz4raa3xdgf2ziq8-patchelf-0.10-pre-20180509/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/75s48viz7qw1k0flrz4raa3xdgf2ziq8-patchelf-0.10-pre-20180509/bin
patching script interpreter paths in /nix/store/75s48viz7qw1k0flrz4raa3xdgf2ziq8-patchelf-0.10-pre-20180509
checking for references to /build in /nix/store/75s48viz7qw1k0flrz4raa3xdgf2ziq8-patchelf-0.10-pre-20180509...
```
