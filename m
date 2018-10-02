From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twa: 1.3.1 -> 1.5.1
Date: Tue, 02 Oct 2018 18:38:38 +0000
Message-ID: <47675.c426385032@nixpkgs.nixlore.dev>
In-Reply-To: <47675@nixpkgs.nixlore.dev>
References: <47675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47675#issuecomment-426385032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47675&attempt_id=ef50cad0-41c6-4511-b4ae-a9bcd953d097)

Attempted: twa

Partial log (click to expand)
```
no configure script, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/8v06bga7n4a6siya1arx8rs0hmx7j6id-twa-1.5.1/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8v06bga7n4a6siya1arx8rs0hmx7j6id-twa-1.5.1/bin
patching script interpreter paths in /nix/store/8v06bga7n4a6siya1arx8rs0hmx7j6id-twa-1.5.1
/nix/store/8v06bga7n4a6siya1arx8rs0hmx7j6id-twa-1.5.1/bin/.twa-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/8v06bga7n4a6siya1arx8rs0hmx7j6id-twa-1.5.1/bin/tscore: interpreter directive changed from "/usr/bin/awk -f" to "/nix/store/bn0ingjfw76qyfnkh96ykz0hqp9mkyzf-gawk-4.2.1/bin/awk -f"
/nix/store/8v06bga7n4a6siya1arx8rs0hmx7j6id-twa-1.5.1
```
