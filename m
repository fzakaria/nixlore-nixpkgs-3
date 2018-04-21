From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Altcoins: Add go-ubiq
Date: Sat, 21 Apr 2018 20:40:05 +0000
Message-ID: <32532.c383328064@nixpkgs.nixlore.dev>
In-Reply-To: <32532@nixpkgs.nixlore.dev>
References: <32532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32532#issuecomment-383328064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32532&attempt_id=b9410eaf-0804-4885-b459-559aa756330b)

Attempted: go-ubiq

Partial log (click to expand)
```
building
build/env.sh go run build/ci.go install ./cmd/gubiq
go: disabling cache (/homeless-shelter/.cache/go-build) due to initialization failure: mkdir /homeless-shelter: permission denied
ci.go:161: You have Go version go1.10.1
ci.go:162: go-ubiq requires at least Go version 1.4 and cannot
ci.go:163: be compiled with an earlier version. Please upgrade your Go installation.
exit status 1
make: *** [Makefile:15: gubiq] Error 1
builder for '/nix/store/43adpqzqmqm9vc59lyak4q6fbq2aa6lz-go-ubiq-1.5.12.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/43adpqzqmqm9vc59lyak4q6fbq2aa6lz-go-ubiq-1.5.12.drv' failed
```
