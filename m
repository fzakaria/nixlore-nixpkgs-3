From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: init at 1.0.5
Date: Mon, 20 Aug 2018 03:14:09 +0000
Message-ID: <45361.c414186119@nixpkgs.nixlore.dev>
In-Reply-To: <45361@nixpkgs.nixlore.dev>
References: <45361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45361#issuecomment-414186119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45361&attempt_id=b4b86a26-5a97-4a9e-9fa5-70a8bc84177e)

Attempted: wabt

Partial log (click to expand)
```
shrinking /nix/store/q1qn46x7f38ip27n4xyk1wxjzd2b0s9p-wabt-1.0.5/bin/wasm2c
shrinking /nix/store/q1qn46x7f38ip27n4xyk1wxjzd2b0s9p-wabt-1.0.5/bin/wasm-opcodecnt
shrinking /nix/store/q1qn46x7f38ip27n4xyk1wxjzd2b0s9p-wabt-1.0.5/bin/wat-desugar
shrinking /nix/store/q1qn46x7f38ip27n4xyk1wxjzd2b0s9p-wabt-1.0.5/bin/wasm2wat
shrinking /nix/store/q1qn46x7f38ip27n4xyk1wxjzd2b0s9p-wabt-1.0.5/bin/wasm-validate
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q1qn46x7f38ip27n4xyk1wxjzd2b0s9p-wabt-1.0.5/bin
patching script interpreter paths in /nix/store/q1qn46x7f38ip27n4xyk1wxjzd2b0s9p-wabt-1.0.5
checking for references to /build in /nix/store/q1qn46x7f38ip27n4xyk1wxjzd2b0s9p-wabt-1.0.5...
/nix/store/q1qn46x7f38ip27n4xyk1wxjzd2b0s9p-wabt-1.0.5
```
