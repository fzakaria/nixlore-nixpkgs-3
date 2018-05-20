From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-rs: Fix darwin build
Date: Sun, 20 May 2018 22:53:03 +0000
Message-ID: <40840.c390519064@nixpkgs.nixlore.dev>
In-Reply-To: <40840@nixpkgs.nixlore.dev>
References: <40840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40840#issuecomment-390519064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40840&attempt_id=9e7e2c5c-4901-4d82-b817-4f9aa04e0cb1)

Attempted: powerline-rs

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/build'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/native'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6vs8z310yy5z4l9l6bpw132afqjh6gqf-powerline-rs-0.1.7/bin
patching script interpreter paths in /nix/store/6vs8z310yy5z4l9l6bpw132afqjh6gqf-powerline-rs-0.1.7
/nix/store/6vs8z310yy5z4l9l6bpw132afqjh6gqf-powerline-rs-0.1.7
```
