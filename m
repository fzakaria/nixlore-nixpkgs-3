From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Altcoins: Add go-ubiq
Date: Sat, 21 Apr 2018 19:35:36 +0000
Message-ID: <32532.c383323901@nixpkgs.nixlore.dev>
In-Reply-To: <32532@nixpkgs.nixlore.dev>
References: <32532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32532#issuecomment-383323901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32532&attempt_id=ad8aaa5c-e3c7-4af7-87d0-1976cc4b8cfa)

Attempted: go-ubiq

Partial log (click to expand)
```
building
build/env.sh go run build/ci.go install ./cmd/gubiq
go: disabling cache (/homeless-shelter/Library/Caches/go-build) due to initialization failure: mkdir /homeless-shelter: permission denied
ci.go:161: You have Go version go1.10.1
ci.go:162: go-ubiq requires at least Go version 1.4 and cannot
ci.go:163: be compiled with an earlier version. Please upgrade your Go installation.
exit status 1
make: *** [Makefile:15: gubiq] Error 1
builder for '/nix/store/shn3vpvxm7cz20xa2fl976096ykf2l5p-go-ubiq-1.5.12.drv' failed with exit code 2
error: build of '/nix/store/shn3vpvxm7cz20xa2fl976096ykf2l5p-go-ubiq-1.5.12.drv' failed
```
