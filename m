From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-rs: Fix darwin build
Date: Sun, 20 May 2018 22:52:14 +0000
Message-ID: <40840.c390519026@nixpkgs.nixlore.dev>
In-Reply-To: <40840@nixpkgs.nixlore.dev>
References: <40840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40840#issuecomment-390519026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40840&attempt_id=7e8f7af2-5a02-45f3-84a6-c350b269f68f)

Attempted: powerline-rs

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7lxk702dnx5k84csffdfnzvr2hd4ip8c-powerline-rs-0.1.7
shrinking /nix/store/7lxk702dnx5k84csffdfnzvr2hd4ip8c-powerline-rs-0.1.7/bin/powerline-rs
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7lxk702dnx5k84csffdfnzvr2hd4ip8c-powerline-rs-0.1.7/bin
patching script interpreter paths in /nix/store/7lxk702dnx5k84csffdfnzvr2hd4ip8c-powerline-rs-0.1.7
checking for references to /build in /nix/store/7lxk702dnx5k84csffdfnzvr2hd4ip8c-powerline-rs-0.1.7...
/nix/store/7lxk702dnx5k84csffdfnzvr2hd4ip8c-powerline-rs-0.1.7
```
