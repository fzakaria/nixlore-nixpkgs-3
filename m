From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspcud: 1.9.1 -> 1.9.4
Date: Sat, 24 Feb 2018 19:03:21 +0000
Message-ID: <35483.c368251375@nixpkgs.nixlore.dev>
In-Reply-To: <35483@nixpkgs.nixlore.dev>
References: <35483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35483#issuecomment-368251375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35483&attempt_id=1741e90c-1cf5-42b4-b9ec-db19cdc0ebd9)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g6w6zhs85linj3f2iz23p14kfpinx7q4-aspcud-1.9.4
shrinking /nix/store/g6w6zhs85linj3f2iz23p14kfpinx7q4-aspcud-1.9.4/bin/aspcud
shrinking /nix/store/g6w6zhs85linj3f2iz23p14kfpinx7q4-aspcud-1.9.4/bin/cudf2lp
gzipping man pages under /nix/store/g6w6zhs85linj3f2iz23p14kfpinx7q4-aspcud-1.9.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g6w6zhs85linj3f2iz23p14kfpinx7q4-aspcud-1.9.4/bin
patching script interpreter paths in /nix/store/g6w6zhs85linj3f2iz23p14kfpinx7q4-aspcud-1.9.4
checking for references to /build in /nix/store/g6w6zhs85linj3f2iz23p14kfpinx7q4-aspcud-1.9.4...
/nix/store/g6w6zhs85linj3f2iz23p14kfpinx7q4-aspcud-1.9.4
```
