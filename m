From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 10.0.0 -> 10.3.0
Date: Wed, 30 May 2018 02:43:18 +0000
Message-ID: <41172.c393012518@nixpkgs.nixlore.dev>
In-Reply-To: <41172@nixpkgs.nixlore.dev>
References: <41172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41172#issuecomment-393012518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41172&attempt_id=7fe70368-9ade-488c-96e0-0641c0a9213f)

Attempted: nodejs-10_x

Partial log (click to expand)
```
└───────────────────────────────────────────────────────────────┘
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wab1prmd5vmc3zznkk3ivbc1rxfm6bxl-nodejs-10.3.0
shrinking /nix/store/wab1prmd5vmc3zznkk3ivbc1rxfm6bxl-nodejs-10.3.0/bin/node
gzipping man pages under /nix/store/wab1prmd5vmc3zznkk3ivbc1rxfm6bxl-nodejs-10.3.0/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wab1prmd5vmc3zznkk3ivbc1rxfm6bxl-nodejs-10.3.0/lib  /nix/store/wab1prmd5vmc3zznkk3ivbc1rxfm6bxl-nodejs-10.3.0/bin
patching script interpreter paths in /nix/store/wab1prmd5vmc3zznkk3ivbc1rxfm6bxl-nodejs-10.3.0
checking for references to /build in /nix/store/wab1prmd5vmc3zznkk3ivbc1rxfm6bxl-nodejs-10.3.0...
/nix/store/wab1prmd5vmc3zznkk3ivbc1rxfm6bxl-nodejs-10.3.0
```
