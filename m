From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.2 -> 9.12.2-P2
Date: Tue, 25 Sep 2018 14:32:41 +0000
Message-ID: <47324.c424367614@nixpkgs.nixlore.dev>
In-Reply-To: <47324@nixpkgs.nixlore.dev>
References: <47324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47324#issuecomment-424367614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47324&attempt_id=0d4deeed-2945-4c52-aea1-20366fc78fd3)

Attempted: bind

Partial log (click to expand)
```
  /nix/store/r5sw4jlxf5sl1ilak0bqh82crrcmfnln-bind-9.12.2-P2.drv
building '/nix/store/gzlkcr0y3w5m0056k7w154v9i3ryghgh-bind-9.12.2-P2.tar.gz.drv'...
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: Resource temporarily unavailable
builder for '/nix/store/gzlkcr0y3w5m0056k7w154v9i3ryghgh-bind-9.12.2-P2.tar.gz.drv' failed with exit code 254
cannot build derivation '/nix/store/r5sw4jlxf5sl1ilak0bqh82crrcmfnln-bind-9.12.2-P2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/r5sw4jlxf5sl1ilak0bqh82crrcmfnln-bind-9.12.2-P2.drv' failed
```
