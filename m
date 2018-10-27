From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.litecoin: 0.16.2 -> 0.16.3
Date: Sat, 27 Oct 2018 12:56:55 +0000
Message-ID: <49247.c433618052@nixpkgs.nixlore.dev>
In-Reply-To: <49247@nixpkgs.nixlore.dev>
References: <49247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49247#issuecomment-433618052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49247&attempt_id=202300f1-1b5f-439e-b10a-942952f7ffc1)

Attempted: altcoins.litecoin

Partial log (click to expand)
```
shrinking /nix/store/c5h83y8xds4a3d27qc7fcg1cgscwm30j-litecoin-0.16.3/bin/litecoin-qt
shrinking /nix/store/c5h83y8xds4a3d27qc7fcg1cgscwm30j-litecoin-0.16.3/bin/litecoin-cli
shrinking /nix/store/c5h83y8xds4a3d27qc7fcg1cgscwm30j-litecoin-0.16.3/bin/litecoin-tx
shrinking /nix/store/c5h83y8xds4a3d27qc7fcg1cgscwm30j-litecoin-0.16.3/lib/libbitcoinconsensus.so.0.0.0
gzipping man pages under /nix/store/c5h83y8xds4a3d27qc7fcg1cgscwm30j-litecoin-0.16.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c5h83y8xds4a3d27qc7fcg1cgscwm30j-litecoin-0.16.3/lib  /nix/store/c5h83y8xds4a3d27qc7fcg1cgscwm30j-litecoin-0.16.3/bin
patching script interpreter paths in /nix/store/c5h83y8xds4a3d27qc7fcg1cgscwm30j-litecoin-0.16.3
checking for references to /build in /nix/store/c5h83y8xds4a3d27qc7fcg1cgscwm30j-litecoin-0.16.3...
/nix/store/c5h83y8xds4a3d27qc7fcg1cgscwm30j-litecoin-0.16.3
```
