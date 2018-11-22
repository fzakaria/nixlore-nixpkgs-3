From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 15:18:57 +0000
Message-ID: <50835.c441060470@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441060470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=ea72c535-dcbf-4de2-ac2d-fe7706b9c76e)

Attempted: go_1_11

Partial log (click to expand)
```
Building packages and commands for linux/arm64.
----
Bootstrap toolchain for linux/arm64 installed in /build/go-linux-arm64-bootstrap.
Building tbz.
-rw-r--r-- 1 nixbld nixbld 94959370 Nov 22 15:18 /build/go-linux-arm64-bootstrap.tbz
running tests
go: cannot find GOROOT directory: /root/src/usr/share/go-linux-arm64-bootstrap
go: cannot find GOROOT directory: /root/src/usr/share/go-linux-arm64-bootstrap
builder for '/nix/store/ngqy855pmhvr3ga36vngsm2650rq1ll2-go-1.11.2.drv' failed with exit code 2
error: build of '/nix/store/ngqy855pmhvr3ga36vngsm2650rq1ll2-go-1.11.2.drv' failed
```
