From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.36.0 -> 0.36.1
Date: Fri, 11 May 2018 07:35:29 +0000
Message-ID: <40321.c388285885@nixpkgs.nixlore.dev>
In-Reply-To: <40321@nixpkgs.nixlore.dev>
References: <40321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40321#issuecomment-388285885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40321&attempt_id=44e47dee-0a2e-4890-b258-22d69694b3a7)

Attempted: rust-bindgen

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qq6r901xnabq1ypxsisxblcaadv8dscw-rust-bindgen-0.36.1
shrinking /nix/store/qq6r901xnabq1ypxsisxblcaadv8dscw-rust-bindgen-0.36.1/bin/.bindgen-wrapped
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qq6r901xnabq1ypxsisxblcaadv8dscw-rust-bindgen-0.36.1/bin
patching script interpreter paths in /nix/store/qq6r901xnabq1ypxsisxblcaadv8dscw-rust-bindgen-0.36.1
checking for references to /build in /nix/store/qq6r901xnabq1ypxsisxblcaadv8dscw-rust-bindgen-0.36.1...
/nix/store/qq6r901xnabq1ypxsisxblcaadv8dscw-rust-bindgen-0.36.1
```
