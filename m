From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-rs: init at 0.1.6
Date: Sat, 05 May 2018 14:32:58 +0000
Message-ID: <40002.c386809753@nixpkgs.nixlore.dev>
In-Reply-To: <40002@nixpkgs.nixlore.dev>
References: <40002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40002#issuecomment-386809753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40002&attempt_id=a1397318-63ec-4121-8092-85904ec7a1a5)

Attempted: powerline-rs

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/build'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dh1gacfq3pc9irr0ifbsgyksfbsr8dw5-powerline-rs-0.1.6
shrinking /nix/store/dh1gacfq3pc9irr0ifbsgyksfbsr8dw5-powerline-rs-0.1.6/bin/powerline-rs
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dh1gacfq3pc9irr0ifbsgyksfbsr8dw5-powerline-rs-0.1.6/bin
patching script interpreter paths in /nix/store/dh1gacfq3pc9irr0ifbsgyksfbsr8dw5-powerline-rs-0.1.6
checking for references to /build in /nix/store/dh1gacfq3pc9irr0ifbsgyksfbsr8dw5-powerline-rs-0.1.6...
/nix/store/dh1gacfq3pc9irr0ifbsgyksfbsr8dw5-powerline-rs-0.1.6
```
