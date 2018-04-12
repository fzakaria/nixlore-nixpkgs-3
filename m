From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4ri: init at 20140914
Date: Thu, 12 Apr 2018 10:47:16 +0000
Message-ID: <38762.c380761471@nixpkgs.nixlore.dev>
In-Reply-To: <38762@nixpkgs.nixlore.dev>
References: <38762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38762#issuecomment-380761471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38762&attempt_id=146c693e-a9bc-4a86-9c64-f5c01a09e17e)

Attempted: m4ri

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/55ks5wa515m2px5zfzwwfch7380bzl5c-m4ri-20140914
shrinking /nix/store/55ks5wa515m2px5zfzwwfch7380bzl5c-m4ri-20140914/lib/libm4ri-0.0.20140914.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/55ks5wa515m2px5zfzwwfch7380bzl5c-m4ri-20140914/lib
patching script interpreter paths in /nix/store/55ks5wa515m2px5zfzwwfch7380bzl5c-m4ri-20140914
checking for references to /build in /nix/store/55ks5wa515m2px5zfzwwfch7380bzl5c-m4ri-20140914...
/nix/store/55ks5wa515m2px5zfzwwfch7380bzl5c-m4ri-20140914
```
