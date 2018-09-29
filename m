From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: add zlib dep for compression support
Date: Sat, 29 Sep 2018 04:14:58 +0000
Message-ID: <47508.c425614325@nixpkgs.nixlore.dev>
In-Reply-To: <47508@nixpkgs.nixlore.dev>
References: <47508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47508#issuecomment-425614325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47508&attempt_id=3d96a7d0-1c73-4b41-bbb4-3e4b7440bbdc)

Attempted: isync

Partial log (click to expand)
```
 /nix/store/4x7dp4fkx81bf1iw4kphpbfpick844rs-coreutils-8.29/bin/install -c -m 644 README TODO NEWS ChangeLog AUTHORS '/nix/store/2jyzk2qqmlfp6wnbrqxb3i6dh390ixfw-isync-1.3.0/share/doc/isync'
make[2]: Leaving directory '/private/tmp/nix-build-isync-1.3.0.drv-0/isync-1.3.0'
make[1]: Leaving directory '/private/tmp/nix-build-isync-1.3.0.drv-0/isync-1.3.0'
post-installation fixup
gzipping man pages under /nix/store/2jyzk2qqmlfp6wnbrqxb3i6dh390ixfw-isync-1.3.0/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2jyzk2qqmlfp6wnbrqxb3i6dh390ixfw-isync-1.3.0/bin
patching script interpreter paths in /nix/store/2jyzk2qqmlfp6wnbrqxb3i6dh390ixfw-isync-1.3.0
/nix/store/2jyzk2qqmlfp6wnbrqxb3i6dh390ixfw-isync-1.3.0/bin/mbsync-get-cert: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/2jyzk2qqmlfp6wnbrqxb3i6dh390ixfw-isync-1.3.0
```
