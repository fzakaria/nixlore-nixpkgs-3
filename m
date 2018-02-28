From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samplv1: 0.8.5 -> 0.8.6
Date: Wed, 28 Feb 2018 03:58:26 +0000
Message-ID: <36009.c369113894@nixpkgs.nixlore.dev>
In-Reply-To: <36009@nixpkgs.nixlore.dev>
References: <36009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36009#issuecomment-369113894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36009&attempt_id=c2e8c974-db1a-4649-a7f0-511cdfd27af5)

Partial log (click to expand)
```
shrinking /nix/store/129kph83v0yw4jx5bgzb31127w3d1jwp-samplv1-0.8.6/lib/lv2/samplv1.lv2/samplv1_ui.so
shrinking /nix/store/129kph83v0yw4jx5bgzb31127w3d1jwp-samplv1-0.8.6/lib/libsamplv1.so.0.8.6
shrinking /nix/store/129kph83v0yw4jx5bgzb31127w3d1jwp-samplv1-0.8.6/lib/libsamplv1_ui.so.0.8.6
gzipping man pages under /nix/store/129kph83v0yw4jx5bgzb31127w3d1jwp-samplv1-0.8.6/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/129kph83v0yw4jx5bgzb31127w3d1jwp-samplv1-0.8.6/lib  /nix/store/129kph83v0yw4jx5bgzb31127w3d1jwp-samplv1-0.8.6/bin 
patching script interpreter paths in /nix/store/129kph83v0yw4jx5bgzb31127w3d1jwp-samplv1-0.8.6
checking for references to /tmp/nix-build-samplv1-0.8.6.drv-0 in /nix/store/129kph83v0yw4jx5bgzb31127w3d1jwp-samplv1-0.8.6...
postPatchMkspecs
/nix/store/129kph83v0yw4jx5bgzb31127w3d1jwp-samplv1-0.8.6
```
