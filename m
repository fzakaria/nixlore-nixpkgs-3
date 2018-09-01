From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipfs-cluster: init at v0.5.0
Date: Sat, 01 Sep 2018 23:25:57 +0000
Message-ID: <45818.c417894163@nixpkgs.nixlore.dev>
In-Reply-To: <45818@nixpkgs.nixlore.dev>
References: <45818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45818#issuecomment-417894163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45818&attempt_id=a9edd5fa-ad54-4c47-b822-045db568968a)

Attempted: ipfs-cluster

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/649p6k8iy514d8l6qzxpbimk32ys3np1-ipfs-cluster-0.5.0-bin
shrinking /nix/store/649p6k8iy514d8l6qzxpbimk32ys3np1-ipfs-cluster-0.5.0-bin/bin/ipfs-cluster-service
shrinking /nix/store/649p6k8iy514d8l6qzxpbimk32ys3np1-ipfs-cluster-0.5.0-bin/bin/ipfs-cluster-ctl
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/649p6k8iy514d8l6qzxpbimk32ys3np1-ipfs-cluster-0.5.0-bin/bin
patching script interpreter paths in /nix/store/649p6k8iy514d8l6qzxpbimk32ys3np1-ipfs-cluster-0.5.0-bin
checking for references to /build in /nix/store/649p6k8iy514d8l6qzxpbimk32ys3np1-ipfs-cluster-0.5.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/649p6k8iy514d8l6qzxpbimk32ys3np1-ipfs-cluster-0.5.0-bin
```
