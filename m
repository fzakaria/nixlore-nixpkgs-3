From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.40.0 -> 0.42.2
Date: Thu, 11 Oct 2018 21:53:43 +0000
Message-ID: <48236.c429131951@nixpkgs.nixlore.dev>
In-Reply-To: <48236@nixpkgs.nixlore.dev>
References: <48236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48236#issuecomment-429131951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48236&attempt_id=f8d985c1-bcd9-4870-9aa0-7fd7b6f1c2be)

Attempted: rust-bindgen

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qmbsacs5ryhcflz3w6zrh20l0k65k1z0-rust-bindgen-0.42.2
shrinking /nix/store/qmbsacs5ryhcflz3w6zrh20l0k65k1z0-rust-bindgen-0.42.2/bin/.bindgen-wrapped
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qmbsacs5ryhcflz3w6zrh20l0k65k1z0-rust-bindgen-0.42.2/bin
patching script interpreter paths in /nix/store/qmbsacs5ryhcflz3w6zrh20l0k65k1z0-rust-bindgen-0.42.2
/nix/store/qmbsacs5ryhcflz3w6zrh20l0k65k1z0-rust-bindgen-0.42.2/bin/bindgen: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/qmbsacs5ryhcflz3w6zrh20l0k65k1z0-rust-bindgen-0.42.2...
/nix/store/qmbsacs5ryhcflz3w6zrh20l0k65k1z0-rust-bindgen-0.42.2
```
