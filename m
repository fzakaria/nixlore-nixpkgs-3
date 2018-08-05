From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sun, 05 Aug 2018 16:03:54 +0000
Message-ID: <44446.c410529927@nixpkgs.nixlore.dev>
In-Reply-To: <44446@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#issuecomment-410529927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44446&attempt_id=f53e013a-2658-4cf0-b94e-93949d7e120e)

Attempted: searx

Partial log (click to expand)
```
Successfully installed searx-0.14.0
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xs454pbyzb2rqbjj518vvybwavk8l4g1-searx-0.14.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xs454pbyzb2rqbjj518vvybwavk8l4g1-searx-0.14.0/lib  /nix/store/xs454pbyzb2rqbjj518vvybwavk8l4g1-searx-0.14.0/bin
patching script interpreter paths in /nix/store/xs454pbyzb2rqbjj518vvybwavk8l4g1-searx-0.14.0
checking for references to /build in /nix/store/xs454pbyzb2rqbjj518vvybwavk8l4g1-searx-0.14.0...
wrapping `/nix/store/xs454pbyzb2rqbjj518vvybwavk8l4g1-searx-0.14.0/bin/searx-run'...
/nix/store/xs454pbyzb2rqbjj518vvybwavk8l4g1-searx-0.14.0
```
