From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: 1.0.5 -> 1.0.6
Date: Sun, 14 Oct 2018 15:57:15 +0000
Message-ID: <48422.c429637935@nixpkgs.nixlore.dev>
In-Reply-To: <48422@nixpkgs.nixlore.dev>
References: <48422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48422#issuecomment-429637935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48422&attempt_id=3d0d7fd2-cd86-4a02-8784-82996662d189)

Attempted: wabt

Partial log (click to expand)
```
shrinking /nix/store/dbwr94mfs4xmia9j7mjlcdzf2p92n6yh-wabt-1.0.6/bin/wasm2wat
shrinking /nix/store/dbwr94mfs4xmia9j7mjlcdzf2p92n6yh-wabt-1.0.6/bin/wasm-opcodecnt
shrinking /nix/store/dbwr94mfs4xmia9j7mjlcdzf2p92n6yh-wabt-1.0.6/bin/wast2json
shrinking /nix/store/dbwr94mfs4xmia9j7mjlcdzf2p92n6yh-wabt-1.0.6/bin/wasm-strip
gzipping man pages under /nix/store/dbwr94mfs4xmia9j7mjlcdzf2p92n6yh-wabt-1.0.6/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dbwr94mfs4xmia9j7mjlcdzf2p92n6yh-wabt-1.0.6/bin
patching script interpreter paths in /nix/store/dbwr94mfs4xmia9j7mjlcdzf2p92n6yh-wabt-1.0.6
checking for references to /build in /nix/store/dbwr94mfs4xmia9j7mjlcdzf2p92n6yh-wabt-1.0.6...
/nix/store/dbwr94mfs4xmia9j7mjlcdzf2p92n6yh-wabt-1.0.6
```
