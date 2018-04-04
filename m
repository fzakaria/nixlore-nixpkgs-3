From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.9.0.2018-01-15 -> 0.9.0.2018-03-31
Date: Wed, 04 Apr 2018 06:45:26 +0000
Message-ID: <38419.c378497574@nixpkgs.nixlore.dev>
In-Reply-To: <38419@nixpkgs.nixlore.dev>
References: <38419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38419#issuecomment-378497574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38419&attempt_id=a7bcfaa7-2d8f-441b-94ef-884d901c0dd4)

Attempted: i3status-rust

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3z2ikrbzial96jmy2x7f1k0sam2l0i2d-i3status-rust-0.9.0.2018-03-31
shrinking /nix/store/3z2ikrbzial96jmy2x7f1k0sam2l0i2d-i3status-rust-0.9.0.2018-03-31/bin/i3status-rs
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3z2ikrbzial96jmy2x7f1k0sam2l0i2d-i3status-rust-0.9.0.2018-03-31/bin
patching script interpreter paths in /nix/store/3z2ikrbzial96jmy2x7f1k0sam2l0i2d-i3status-rust-0.9.0.2018-03-31
checking for references to /tmp/nix-build-i3status-rust-0.9.0.2018-03-31.drv-0 in /nix/store/3z2ikrbzial96jmy2x7f1k0sam2l0i2d-i3status-rust-0.9.0.2018-03-31...
/nix/store/3z2ikrbzial96jmy2x7f1k0sam2l0i2d-i3status-rust-0.9.0.2018-03-31
```
