From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: 1.0.5 -> 1.0.6
Date: Sun, 14 Oct 2018 15:56:52 +0000
Message-ID: <48422.c429637905@nixpkgs.nixlore.dev>
In-Reply-To: <48422@nixpkgs.nixlore.dev>
References: <48422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48422#issuecomment-429637905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48422&attempt_id=e77d25c3-6da9-44e7-97b1-8f2bfcb0c9b1)

Attempted: wabt

Partial log (click to expand)
```
shrinking /nix/store/1na75wyx75zn5bwj2dxnbnsqsn2aam9l-wabt-1.0.6/bin/wasm2c
shrinking /nix/store/1na75wyx75zn5bwj2dxnbnsqsn2aam9l-wabt-1.0.6/bin/wasm2wat
shrinking /nix/store/1na75wyx75zn5bwj2dxnbnsqsn2aam9l-wabt-1.0.6/bin/wast2json
shrinking /nix/store/1na75wyx75zn5bwj2dxnbnsqsn2aam9l-wabt-1.0.6/bin/wat2wasm
gzipping man pages under /nix/store/1na75wyx75zn5bwj2dxnbnsqsn2aam9l-wabt-1.0.6/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1na75wyx75zn5bwj2dxnbnsqsn2aam9l-wabt-1.0.6/bin
patching script interpreter paths in /nix/store/1na75wyx75zn5bwj2dxnbnsqsn2aam9l-wabt-1.0.6
checking for references to /build in /nix/store/1na75wyx75zn5bwj2dxnbnsqsn2aam9l-wabt-1.0.6...
/nix/store/1na75wyx75zn5bwj2dxnbnsqsn2aam9l-wabt-1.0.6
```
