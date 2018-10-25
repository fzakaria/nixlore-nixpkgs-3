From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.03] firefox{,-bin}: 62.0.3 -> 63.0 & nss: 3.38-> 3.39
Date: Thu, 25 Oct 2018 10:13:13 +0000
Message-ID: <49096.c432995025@nixpkgs.nixlore.dev>
In-Reply-To: <49096@nixpkgs.nixlore.dev>
References: <49096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49096#issuecomment-432995025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49096&attempt_id=81602e44-97ad-48ad-912c-262159accfed)

Attempted: rust-cbindgen

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/626h5ynd42nv77w3q8ijqp9kcv3i7yhg-rust-cbindgen-0.6.3
shrinking /nix/store/626h5ynd42nv77w3q8ijqp9kcv3i7yhg-rust-cbindgen-0.6.3/bin/cbindgen
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/626h5ynd42nv77w3q8ijqp9kcv3i7yhg-rust-cbindgen-0.6.3/bin
patching script interpreter paths in /nix/store/626h5ynd42nv77w3q8ijqp9kcv3i7yhg-rust-cbindgen-0.6.3
checking for references to /build in /nix/store/626h5ynd42nv77w3q8ijqp9kcv3i7yhg-rust-cbindgen-0.6.3...
/nix/store/626h5ynd42nv77w3q8ijqp9kcv3i7yhg-rust-cbindgen-0.6.3
```
