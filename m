From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.36.0 -> 0.36.1
Date: Fri, 11 May 2018 07:33:30 +0000
Message-ID: <40321.c388285440@nixpkgs.nixlore.dev>
In-Reply-To: <40321@nixpkgs.nixlore.dev>
References: <40321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40321#issuecomment-388285440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40321&attempt_id=7ea67329-ed86-42d3-8a87-6333627eec1d)

Attempted: rust-bindgen

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/build'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hdpv98ppj0y2k0b88fr8vdpzy0lbcdv0-rust-bindgen-0.36.1/bin
patching script interpreter paths in /nix/store/hdpv98ppj0y2k0b88fr8vdpzy0lbcdv0-rust-bindgen-0.36.1
/nix/store/hdpv98ppj0y2k0b88fr8vdpzy0lbcdv0-rust-bindgen-0.36.1
```
