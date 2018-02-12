From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.7.1 -> 0.8.0, install shell completions
Date: Mon, 12 Feb 2018 12:57:00 +0000
Message-ID: <34888.c364915085@nixpkgs.nixlore.dev>
In-Reply-To: <34888@nixpkgs.nixlore.dev>
References: <34888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34888#issuecomment-364915085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34888&attempt_id=6c2ddf28-51da-4e2d-9fca-9751bd300fc7)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/build'
post-installation fixup
moving /nix/store/k0afq8w7wwn7kgb5zqzdg2r5lgva1587-ripgrep-0.8.0/man to /nix/store/k0afq8w7wwn7kgb5zqzdg2r5lgva1587-ripgrep-0.8.0/share/man
gzipping man pages under /nix/store/k0afq8w7wwn7kgb5zqzdg2r5lgva1587-ripgrep-0.8.0/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k0afq8w7wwn7kgb5zqzdg2r5lgva1587-ripgrep-0.8.0/bin
patching script interpreter paths in /nix/store/k0afq8w7wwn7kgb5zqzdg2r5lgva1587-ripgrep-0.8.0
/nix/store/k0afq8w7wwn7kgb5zqzdg2r5lgva1587-ripgrep-0.8.0
```
