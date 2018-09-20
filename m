From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxcvbn-c: 2.3 -> 2.4
Date: Thu, 20 Sep 2018 05:15:29 +0000
Message-ID: <46925.c423042763@nixpkgs.nixlore.dev>
In-Reply-To: <46925@nixpkgs.nixlore.dev>
References: <46925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46925#issuecomment-423042763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46925&attempt_id=7207a879-df35-42ff-8c79-14e6845c8b97)

Attempted: zxcvbn-c

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8lpw26gy218xlgqn63drfccjz8x7xzp2-zxcvbn-c-2.4
shrinking /nix/store/8lpw26gy218xlgqn63drfccjz8x7xzp2-zxcvbn-c-2.4/lib/libzxcvbn.so.0.0.0
shrinking /nix/store/8lpw26gy218xlgqn63drfccjz8x7xzp2-zxcvbn-c-2.4/lib/libzxcvbn.so.0
shrinking /nix/store/8lpw26gy218xlgqn63drfccjz8x7xzp2-zxcvbn-c-2.4/lib/libzxcvbn.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8lpw26gy218xlgqn63drfccjz8x7xzp2-zxcvbn-c-2.4/lib
patching script interpreter paths in /nix/store/8lpw26gy218xlgqn63drfccjz8x7xzp2-zxcvbn-c-2.4
checking for references to /build in /nix/store/8lpw26gy218xlgqn63drfccjz8x7xzp2-zxcvbn-c-2.4...
/nix/store/8lpw26gy218xlgqn63drfccjz8x7xzp2-zxcvbn-c-2.4
```
