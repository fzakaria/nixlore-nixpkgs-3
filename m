From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemonbar: 1.2 -> 1.3
Date: Tue, 27 Feb 2018 05:21:38 +0000
Message-ID: <35754.c368751128@nixpkgs.nixlore.dev>
In-Reply-To: <35754@nixpkgs.nixlore.dev>
References: <35754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35754#issuecomment-368751128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35754&attempt_id=34605206-a675-4f90-825f-3b69c199da2a)

Partial log (click to expand)
```
install -D -m 644 lemonbar.1 /nix/store/lczwgqvnqkcm7ynczii1l0xwhvxd3pki-lemonbar-1.3/share/man/man1/lemonbar.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lczwgqvnqkcm7ynczii1l0xwhvxd3pki-lemonbar-1.3
shrinking /nix/store/lczwgqvnqkcm7ynczii1l0xwhvxd3pki-lemonbar-1.3/bin/lemonbar
gzipping man pages under /nix/store/lczwgqvnqkcm7ynczii1l0xwhvxd3pki-lemonbar-1.3/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lczwgqvnqkcm7ynczii1l0xwhvxd3pki-lemonbar-1.3/bin
patching script interpreter paths in /nix/store/lczwgqvnqkcm7ynczii1l0xwhvxd3pki-lemonbar-1.3
checking for references to /build in /nix/store/lczwgqvnqkcm7ynczii1l0xwhvxd3pki-lemonbar-1.3...
/nix/store/lczwgqvnqkcm7ynczii1l0xwhvxd3pki-lemonbar-1.3
```
