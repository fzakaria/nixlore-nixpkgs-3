From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webmetro: init => unstable-20180426
Date: Sun, 20 May 2018 21:24:44 +0000
Message-ID: <39673.c390513945@nixpkgs.nixlore.dev>
In-Reply-To: <39673@nixpkgs.nixlore.dev>
References: <39673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39673#issuecomment-390513945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39673&attempt_id=562f6d3e-9340-4c9f-aac0-4fc017592232)

Attempted: webmetro

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/build'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/native'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f7sfz9hg5vxzs596ddbg6bmkkfw7ap30-webmetro-unstable-20180426/bin
patching script interpreter paths in /nix/store/f7sfz9hg5vxzs596ddbg6bmkkfw7ap30-webmetro-unstable-20180426
/nix/store/f7sfz9hg5vxzs596ddbg6bmkkfw7ap30-webmetro-unstable-20180426
```
