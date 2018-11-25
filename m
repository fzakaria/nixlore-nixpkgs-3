From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.9 -> 1.6.0
Date: Sun, 25 Nov 2018 10:31:24 +0000
Message-ID: <50068.c441430291@nixpkgs.nixlore.dev>
In-Reply-To: <50068@nixpkgs.nixlore.dev>
References: <50068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50068#issuecomment-441430291
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50068&attempt_id=b6eb8363-2cd1-4b9f-869c-01ef4eeccc2b)

Attempted: interception-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sgj9vjywqwvj3chxs9qj37z82mdly7f6-interception-tools-0.1.1
shrinking /nix/store/sgj9vjywqwvj3chxs9qj37z82mdly7f6-interception-tools-0.1.1/bin/uinput
shrinking /nix/store/sgj9vjywqwvj3chxs9qj37z82mdly7f6-interception-tools-0.1.1/bin/intercept
shrinking /nix/store/sgj9vjywqwvj3chxs9qj37z82mdly7f6-interception-tools-0.1.1/bin/udevmon
strip is /nix/store/yyx28sl7a9n4xs9f82v0llpvrmryanan-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sgj9vjywqwvj3chxs9qj37z82mdly7f6-interception-tools-0.1.1/bin
patching script interpreter paths in /nix/store/sgj9vjywqwvj3chxs9qj37z82mdly7f6-interception-tools-0.1.1
checking for references to /build/ in /nix/store/sgj9vjywqwvj3chxs9qj37z82mdly7f6-interception-tools-0.1.1...
/nix/store/sgj9vjywqwvj3chxs9qj37z82mdly7f6-interception-tools-0.1.1
```
