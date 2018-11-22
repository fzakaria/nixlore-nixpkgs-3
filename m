From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 16:19:55 +0000
Message-ID: <50835.c441076350@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441076350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=48275536-0237-4a71-a3e2-ea0122fbca42)

Attempted: go_1_11

Partial log (click to expand)
```
Building Go toolchain3 using go_bootstrap and Go toolchain2.
Building packages and commands for linux/arm64.
---
Installed Go for linux/arm64 in /build/source
Installed commands in /build/source/bin
running tests
go: cannot find GOROOT directory: /root/src/usr/share/go-linux-arm64-bootstrap
go: cannot find GOROOT directory: /root/src/usr/share/go-linux-arm64-bootstrap
builder for '/nix/store/axa2p8skq70ndb08rd8yrm05yfcsrsp5-go-1.11.2.drv' failed with exit code 2
error: build of '/nix/store/axa2p8skq70ndb08rd8yrm05yfcsrsp5-go-1.11.2.drv' failed
```
