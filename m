From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipfs-cluster: init at v0.5.0
Date: Sat, 01 Sep 2018 23:20:58 +0000
Message-ID: <45818.c417893963@nixpkgs.nixlore.dev>
In-Reply-To: <45818@nixpkgs.nixlore.dev>
References: <45818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45818#issuecomment-417893963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45818&attempt_id=c6321bc6-3ce0-45b8-923b-717b5c42034e)

Attempted: ipfs-cluster

Partial log (click to expand)
```
Building Go cmd/dist using /nix/store/29gizw0x73zc6zwgpxsiqcgid7sq57wx-go-bootstrap/share/go.
# _/nix/store/mm8wbc2ybpzy7azlxylv3wsl0c65hj6k-go-1.11/share/go/src/cmd/dist
2018/09/01 23:20:56 Invalid GOARM value. Must be 5, 6, or 7.
builder for '/nix/store/cp2bhq8gjfwggzi5zl2glx0jqdpb81bn-go-1.11.drv' failed with exit code 2
cannot build derivation '/nix/store/cdk4nrzq5lykcpv41n7gwydn6wrqv5ii-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jpm5zgd4n6vkryvs6c8ja32jdgky1wgl-gx-0.12.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kbhsjvsaafblsm6fi9k8ajkjflv6r2wj-gx-go-1.5.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kyxj885h7wg0x26v64rss00hhd15c7zb-ipfs-cluster-0.5.0-gxdeps.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jk48ni2xqpv2jr0nqrhmv1gm7q2cm314-ipfs-cluster-0.5.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/jk48ni2xqpv2jr0nqrhmv1gm7q2cm314-ipfs-cluster-0.5.0.drv' failed
```
