From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree: 1.7.0 -> 1.8.0
Date: Sun, 18 Nov 2018 07:16:29 +0000
Message-ID: <50548.c439672924@nixpkgs.nixlore.dev>
In-Reply-To: <50548@nixpkgs.nixlore.dev>
References: <50548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50548#issuecomment-439672924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50548&attempt_id=eb01f6b1-485a-4133-a4c8-20210f2e308d)

Attempted: tree

Partial log (click to expand)
```
install doc/tree.1 /nix/store/xrzkdq7smivw5xpiqqfyx0379w8kbx6y-tree-1.8.0/share/man/man1/tree.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xrzkdq7smivw5xpiqqfyx0379w8kbx6y-tree-1.8.0
shrinking /nix/store/xrzkdq7smivw5xpiqqfyx0379w8kbx6y-tree-1.8.0/bin/tree
gzipping man pages under /nix/store/xrzkdq7smivw5xpiqqfyx0379w8kbx6y-tree-1.8.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xrzkdq7smivw5xpiqqfyx0379w8kbx6y-tree-1.8.0/bin
patching script interpreter paths in /nix/store/xrzkdq7smivw5xpiqqfyx0379w8kbx6y-tree-1.8.0
checking for references to /build in /nix/store/xrzkdq7smivw5xpiqqfyx0379w8kbx6y-tree-1.8.0...
/nix/store/xrzkdq7smivw5xpiqqfyx0379w8kbx6y-tree-1.8.0
```
