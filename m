From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 18:02:41 +0000
Message-ID: <50835.c441096477@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441096477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=6fbae7b4-7ad9-403a-9c76-26addb9e1e47)

Attempted: direnv

Partial log (click to expand)
```
strip is /nix/store/yyx28sl7a9n4xs9f82v0llpvrmryanan-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gydlf1lmqd7nwijwgdaw5h7aisak3qvy-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/gydlf1lmqd7nwijwgdaw5h7aisak3qvy-direnv-2.17.0-bin
checking for references to /build/ in /nix/store/gydlf1lmqd7nwijwgdaw5h7aisak3qvy-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/yln8y3alsc2zxzyrhs61axc9y6m1wipk-direnv-2.17.0
strip is /nix/store/yyx28sl7a9n4xs9f82v0llpvrmryanan-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/yln8y3alsc2zxzyrhs61axc9y6m1wipk-direnv-2.17.0
checking for references to /build/ in /nix/store/yln8y3alsc2zxzyrhs61axc9y6m1wipk-direnv-2.17.0...
/nix/store/gydlf1lmqd7nwijwgdaw5h7aisak3qvy-direnv-2.17.0-bin
```
