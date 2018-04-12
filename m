From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.35.0 -> 0.36.0
Date: Thu, 12 Apr 2018 20:15:48 +0000
Message-ID: <38867.c380930974@nixpkgs.nixlore.dev>
In-Reply-To: <38867@nixpkgs.nixlore.dev>
References: <38867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38867#issuecomment-380930974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38867&attempt_id=e41e7d40-ae0f-4f88-bafe-56a732e23de3)

Attempted: rust-bindgen

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/native'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bbncdjk892pkdz0pwvfrw6h41gwcj1c5-rust-bindgen-0.36.0
shrinking /nix/store/bbncdjk892pkdz0pwvfrw6h41gwcj1c5-rust-bindgen-0.36.0/bin/.bindgen-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bbncdjk892pkdz0pwvfrw6h41gwcj1c5-rust-bindgen-0.36.0/bin 
patching script interpreter paths in /nix/store/bbncdjk892pkdz0pwvfrw6h41gwcj1c5-rust-bindgen-0.36.0
checking for references to /build in /nix/store/bbncdjk892pkdz0pwvfrw6h41gwcj1c5-rust-bindgen-0.36.0...
/nix/store/bbncdjk892pkdz0pwvfrw6h41gwcj1c5-rust-bindgen-0.36.0
```
