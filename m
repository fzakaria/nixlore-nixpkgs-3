From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-rs: Fix darwin build
Date: Sun, 20 May 2018 22:54:19 +0000
Message-ID: <40840.c390519135@nixpkgs.nixlore.dev>
In-Reply-To: <40840@nixpkgs.nixlore.dev>
References: <40840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40840#issuecomment-390519135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40840&attempt_id=2b5d59c3-9cb1-4620-a522-888a726bba7f)

Attempted: powerline-rs

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y760cpqbipaqchzx8h97df7v2wjcbz0d-powerline-rs-0.1.7
shrinking /nix/store/y760cpqbipaqchzx8h97df7v2wjcbz0d-powerline-rs-0.1.7/bin/powerline-rs
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y760cpqbipaqchzx8h97df7v2wjcbz0d-powerline-rs-0.1.7/bin
patching script interpreter paths in /nix/store/y760cpqbipaqchzx8h97df7v2wjcbz0d-powerline-rs-0.1.7
checking for references to /build in /nix/store/y760cpqbipaqchzx8h97df7v2wjcbz0d-powerline-rs-0.1.7...
/nix/store/y760cpqbipaqchzx8h97df7v2wjcbz0d-powerline-rs-0.1.7
```
