From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.1.0 -> 1.1.1
Date: Wed, 11 Jul 2018 13:11:25 +0000
Message-ID: <43349.c404163424@nixpkgs.nixlore.dev>
In-Reply-To: <43349@nixpkgs.nixlore.dev>
References: <43349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43349#issuecomment-404163424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43349&attempt_id=834cf5cb-8b92-4fe7-9a25-2f9ad47faed4)

Attempted: containerd

Partial log (click to expand)
```
shrinking /nix/store/ypnsam973m9mgrbl807q5f8y1fmc24hk-containerd-1.1.1/bin/ctr
shrinking /nix/store/ypnsam973m9mgrbl807q5f8y1fmc24hk-containerd-1.1.1/bin/containerd-stress
shrinking /nix/store/ypnsam973m9mgrbl807q5f8y1fmc24hk-containerd-1.1.1/bin/containerd-shim
cannot find section .dynamic
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ypnsam973m9mgrbl807q5f8y1fmc24hk-containerd-1.1.1/bin 
patching script interpreter paths in /nix/store/ypnsam973m9mgrbl807q5f8y1fmc24hk-containerd-1.1.1
checking for references to /tmp/nix-build-containerd-1.1.1.drv-0 in /nix/store/ypnsam973m9mgrbl807q5f8y1fmc24hk-containerd-1.1.1...
cannot find section .dynamic
/nix/store/ypnsam973m9mgrbl807q5f8y1fmc24hk-containerd-1.1.1
```
