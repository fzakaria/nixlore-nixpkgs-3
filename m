From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: fix build on darwin
Date: Thu, 01 Mar 2018 17:38:44 +0000
Message-ID: <36179.c369669946@nixpkgs.nixlore.dev>
In-Reply-To: <36179@nixpkgs.nixlore.dev>
References: <36179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36179#issuecomment-369669946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36179&attempt_id=eabe4125-5f1d-41e1-9fc2-1c1d4b0dbf5a)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/build'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/native'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mkxx0hxf8c4i9v9cmqgp8fdxml0ynyrd-exa-0.8.0/bin
patching script interpreter paths in /nix/store/mkxx0hxf8c4i9v9cmqgp8fdxml0ynyrd-exa-0.8.0
/nix/store/mkxx0hxf8c4i9v9cmqgp8fdxml0ynyrd-exa-0.8.0
```
