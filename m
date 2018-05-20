From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webmetro: init => unstable-20180426
Date: Sun, 20 May 2018 21:24:53 +0000
Message-ID: <39673.c390513952@nixpkgs.nixlore.dev>
In-Reply-To: <39673@nixpkgs.nixlore.dev>
References: <39673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39673#issuecomment-390513952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39673&attempt_id=6dca8243-c6d6-432a-be69-6c044889caf4)

Attempted: webmetro

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jai6z5lhk0kkhiap78fymm12ivkf3ysc-webmetro-unstable-20180426
shrinking /nix/store/jai6z5lhk0kkhiap78fymm12ivkf3ysc-webmetro-unstable-20180426/bin/webmetro
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jai6z5lhk0kkhiap78fymm12ivkf3ysc-webmetro-unstable-20180426/bin
patching script interpreter paths in /nix/store/jai6z5lhk0kkhiap78fymm12ivkf3ysc-webmetro-unstable-20180426
checking for references to /build in /nix/store/jai6z5lhk0kkhiap78fymm12ivkf3ysc-webmetro-unstable-20180426...
/nix/store/jai6z5lhk0kkhiap78fymm12ivkf3ysc-webmetro-unstable-20180426
```
