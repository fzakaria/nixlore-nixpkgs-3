From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editline: init at 1.15.3
Date: Wed, 13 Jun 2018 22:25:05 +0000
Message-ID: <41950.c397107440@nixpkgs.nixlore.dev>
In-Reply-To: <41950@nixpkgs.nixlore.dev>
References: <41950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41950#issuecomment-397107440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41950&attempt_id=eaebf6b9-22d5-4983-939b-2621b621ea3d)

Attempted: editline

Partial log (click to expand)
```
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/mkdir -p '/nix/store/cmgh9qlry9ycpmzy209v7gcgbg85s4r9-editline-1.15.3/lib/pkgconfig'
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/install -c -m 644 libeditline.pc '/nix/store/cmgh9qlry9ycpmzy209v7gcgbg85s4r9-editline-1.15.3/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-editline-1.15.3.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-editline-1.15.3.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/cmgh9qlry9ycpmzy209v7gcgbg85s4r9-editline-1.15.3/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cmgh9qlry9ycpmzy209v7gcgbg85s4r9-editline-1.15.3/lib
patching script interpreter paths in /nix/store/cmgh9qlry9ycpmzy209v7gcgbg85s4r9-editline-1.15.3
/nix/store/cmgh9qlry9ycpmzy209v7gcgbg85s4r9-editline-1.15.3
```
