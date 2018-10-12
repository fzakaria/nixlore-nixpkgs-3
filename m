From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.40.0 -> 0.42.2
Date: Fri, 12 Oct 2018 13:46:05 +0000
Message-ID: <48236.c429330969@nixpkgs.nixlore.dev>
In-Reply-To: <48236@nixpkgs.nixlore.dev>
References: <48236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48236#issuecomment-429330969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48236&attempt_id=96e67e10-705c-4a9f-b161-15496e8e9848)

Attempted: rust-bindgen

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fijd19kmxkc2hyy2ikfinvdscjpdh8i7-rust-bindgen-0.42.2
shrinking /nix/store/fijd19kmxkc2hyy2ikfinvdscjpdh8i7-rust-bindgen-0.42.2/bin/.bindgen-wrapped
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fijd19kmxkc2hyy2ikfinvdscjpdh8i7-rust-bindgen-0.42.2/bin
patching script interpreter paths in /nix/store/fijd19kmxkc2hyy2ikfinvdscjpdh8i7-rust-bindgen-0.42.2
/nix/store/fijd19kmxkc2hyy2ikfinvdscjpdh8i7-rust-bindgen-0.42.2/bin/bindgen: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/fijd19kmxkc2hyy2ikfinvdscjpdh8i7-rust-bindgen-0.42.2...
/nix/store/fijd19kmxkc2hyy2ikfinvdscjpdh8i7-rust-bindgen-0.42.2
```
