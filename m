From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.9 -> 0.11
Date: Sat, 10 Nov 2018 17:28:26 +0000
Message-ID: <50195.c437600828@nixpkgs.nixlore.dev>
In-Reply-To: <50195@nixpkgs.nixlore.dev>
References: <50195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50195#issuecomment-437600828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50195&attempt_id=d264b080-9d71-42c3-90c0-3d5fb28657c8)

Attempted: iwd

Partial log (click to expand)
```
wrapping `/nix/store/955wsv8wjkiwl87w1lx7as624zxp72ja-iwd-0.11/bin/connect-network'...
shrinking RPATHs of ELF executables and libraries in /nix/store/955wsv8wjkiwl87w1lx7as624zxp72ja-iwd-0.11
shrinking /nix/store/955wsv8wjkiwl87w1lx7as624zxp72ja-iwd-0.11/libexec/iwd
shrinking /nix/store/955wsv8wjkiwl87w1lx7as624zxp72ja-iwd-0.11/bin/iwmon
shrinking /nix/store/955wsv8wjkiwl87w1lx7as624zxp72ja-iwd-0.11/bin/iwctl
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/955wsv8wjkiwl87w1lx7as624zxp72ja-iwd-0.11/lib  /nix/store/955wsv8wjkiwl87w1lx7as624zxp72ja-iwd-0.11/libexec  /nix/store/955wsv8wjkiwl87w1lx7as624zxp72ja-iwd-0.11/bin
patching script interpreter paths in /nix/store/955wsv8wjkiwl87w1lx7as624zxp72ja-iwd-0.11
checking for references to /build in /nix/store/955wsv8wjkiwl87w1lx7as624zxp72ja-iwd-0.11...
/nix/store/955wsv8wjkiwl87w1lx7as624zxp72ja-iwd-0.11
```
