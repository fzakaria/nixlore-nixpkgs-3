From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsixel: 1.7.3 -> 1.8.1
Date: Thu, 14 Jun 2018 12:33:46 +0000
Message-ID: <42005.c397277630@nixpkgs.nixlore.dev>
In-Reply-To: <42005@nixpkgs.nixlore.dev>
References: <42005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42005#issuecomment-397277630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42005&attempt_id=a1a84f9b-d5a9-46dd-be1b-a7f8f6119dc8)

Attempted: libsixel

Partial log (click to expand)
```
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/install -c -m 644 libsixel.pc '/nix/store/lhs22mjy6174fmhcnyfycdxgrdwgmf5r-libsixel-1.8.1/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libsixel-1.8.1.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-libsixel-1.8.1.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/lhs22mjy6174fmhcnyfycdxgrdwgmf5r-libsixel-1.8.1/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lhs22mjy6174fmhcnyfycdxgrdwgmf5r-libsixel-1.8.1/lib  /nix/store/lhs22mjy6174fmhcnyfycdxgrdwgmf5r-libsixel-1.8.1/bin
patching script interpreter paths in /nix/store/lhs22mjy6174fmhcnyfycdxgrdwgmf5r-libsixel-1.8.1
/nix/store/lhs22mjy6174fmhcnyfycdxgrdwgmf5r-libsixel-1.8.1/bin/libsixel-config: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/lhs22mjy6174fmhcnyfycdxgrdwgmf5r-libsixel-1.8.1
```
