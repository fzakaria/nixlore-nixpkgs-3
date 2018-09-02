From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet: v20161215 -> v2.2.2
Date: Sun, 02 Sep 2018 00:25:05 +0000
Message-ID: <45923.c417896351@nixpkgs.nixlore.dev>
In-Reply-To: <45923@nixpkgs.nixlore.dev>
References: <45923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45923#issuecomment-417896351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45923&attempt_id=3ced5555-129a-40f2-8c45-f465f45b6979)

Attempted: packet

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
Building Go cmd/dist using /nix/store/29gizw0x73zc6zwgpxsiqcgid7sq57wx-go-bootstrap/share/go.
# _/nix/store/mm8wbc2ybpzy7azlxylv3wsl0c65hj6k-go-1.11/share/go/src/cmd/dist
2018/09/02 00:25:01 Invalid GOARM value. Must be 5, 6, or 7.
builder for '/nix/store/cp2bhq8gjfwggzi5zl2glx0jqdpb81bn-go-1.11.drv' failed with exit code 2
cannot build derivation '/nix/store/cdk4nrzq5lykcpv41n7gwydn6wrqv5ii-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j6svm5b3p8sr89lx4qzlh8c6y88hqa4j-packet-v2.2.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/j6svm5b3p8sr89lx4qzlh8c6y88hqa4j-packet-v2.2.2.drv' failed
```
