From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.37.0 -> 0.40.0
Date: Thu, 06 Sep 2018 08:13:45 +0000
Message-ID: <46137.c419005849@nixpkgs.nixlore.dev>
In-Reply-To: <46137@nixpkgs.nixlore.dev>
References: <46137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46137#issuecomment-419005849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46137&attempt_id=e0097ec1-8f04-4e4c-b18e-2be770b050e4)

Attempted: rust-bindgen

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/16xk8micnkwnw1gn8n402n81y577qaf8-rust-bindgen-0.40.0
shrinking /nix/store/16xk8micnkwnw1gn8n402n81y577qaf8-rust-bindgen-0.40.0/bin/.bindgen-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/16xk8micnkwnw1gn8n402n81y577qaf8-rust-bindgen-0.40.0/bin
patching script interpreter paths in /nix/store/16xk8micnkwnw1gn8n402n81y577qaf8-rust-bindgen-0.40.0
/nix/store/16xk8micnkwnw1gn8n402n81y577qaf8-rust-bindgen-0.40.0/bin/bindgen: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/16xk8micnkwnw1gn8n402n81y577qaf8-rust-bindgen-0.40.0...
/nix/store/16xk8micnkwnw1gn8n402n81y577qaf8-rust-bindgen-0.40.0
```
