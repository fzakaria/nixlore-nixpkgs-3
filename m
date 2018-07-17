From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.29.0 -> 1.29.1
Date: Tue, 17 Jul 2018 04:13:14 +0000
Message-ID: <43647.c405454007@nixpkgs.nixlore.dev>
In-Reply-To: <43647@nixpkgs.nixlore.dev>
References: <43647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43647#issuecomment-405454007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43647&attempt_id=b91ad873-fe65-4de1-9d57-f92b5d00e8a1)

Attempted: pkgsMusl.utillinux

Partial log (click to expand)
```
strip is /nix/store/9xzscgjlx45myl7dc47239wg0y98kc6d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/a4mrcpnxx82gnsfz4y4d54nk49ryh8w6-libmicrohttpd-0.9.59-devdoc
checking for references to /build in /nix/store/a4mrcpnxx82gnsfz4y4d54nk49ryh8w6-libmicrohttpd-0.9.59-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/bm6k4ppa294his79x04h32cyx584s04c-libmicrohttpd-0.9.59-info
strip is /nix/store/9xzscgjlx45myl7dc47239wg0y98kc6d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bm6k4ppa294his79x04h32cyx584s04c-libmicrohttpd-0.9.59-info
checking for references to /build in /nix/store/bm6k4ppa294his79x04h32cyx584s04c-libmicrohttpd-0.9.59-info...
cannot build derivation '/nix/store/4fckjz87sddkxn3vvb6s7qgsbng7swkx-systemd-238.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/76i1bd028sghrzl0jhq2vhr9arhnjjqg-util-linux-2.32.drv': 1 dependencies couldn't be built
error: build of '/nix/store/76i1bd028sghrzl0jhq2vhr9arhnjjqg-util-linux-2.32.drv' failed
```
