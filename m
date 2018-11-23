From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsjail: 2.7 -> 2.8
Date: Fri, 23 Nov 2018 23:54:41 +0000
Message-ID: <50973.c441330889@nixpkgs.nixlore.dev>
In-Reply-To: <50973@nixpkgs.nixlore.dev>
References: <50973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50973#issuecomment-441330889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50973&attempt_id=33871077-decc-4ac4-92f4-cbedacdc7416)

Attempted: nsjail

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zx1hd6qxkcqyv884k2bxv9ci1abcrpyy-nsjail-2.8
shrinking /nix/store/zx1hd6qxkcqyv884k2bxv9ci1abcrpyy-nsjail-2.8/bin/nsjail
gzipping man pages under /nix/store/zx1hd6qxkcqyv884k2bxv9ci1abcrpyy-nsjail-2.8/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zx1hd6qxkcqyv884k2bxv9ci1abcrpyy-nsjail-2.8/bin
patching script interpreter paths in /nix/store/zx1hd6qxkcqyv884k2bxv9ci1abcrpyy-nsjail-2.8
checking for references to /build in /nix/store/zx1hd6qxkcqyv884k2bxv9ci1abcrpyy-nsjail-2.8...
/nix/store/zx1hd6qxkcqyv884k2bxv9ci1abcrpyy-nsjail-2.8
```
