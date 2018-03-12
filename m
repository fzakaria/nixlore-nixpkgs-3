From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.3.2 -> 1.3.3
Date: Mon, 12 Mar 2018 02:11:22 +0000
Message-ID: <36812.c372174609@nixpkgs.nixlore.dev>
In-Reply-To: <36812@nixpkgs.nixlore.dev>
References: <36812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36812#issuecomment-372174609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36812&attempt_id=703106f9-92d3-4dbc-9caa-492ab4455cb2)

Attempted: gitea

Partial log (click to expand)
```
/private/tmp/nix-build-gitea-1.3.3.drv-0
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qs5z5q2hg8mhqxxjhxshfh48d7cw3m41-gitea-1.3.3-bin/bin
patching script interpreter paths in /nix/store/qs5z5q2hg8mhqxxjhxshfh48d7cw3m41-gitea-1.3.3-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/hwdv1w27p58211gvys3qin33mib3xasb-gitea-1.3.3
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/3j4hs4a2fm39d3i6p0l22zqhq05m385p-gitea-1.3.3-data
/nix/store/qs5z5q2hg8mhqxxjhxshfh48d7cw3m41-gitea-1.3.3-bin
```
