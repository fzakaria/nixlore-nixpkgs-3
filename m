From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: 3.17 -> 3.18
Date: Fri, 24 Aug 2018 07:44:19 +0000
Message-ID: <45554.c415679922@nixpkgs.nixlore.dev>
In-Reply-To: <45554@nixpkgs.nixlore.dev>
References: <45554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45554#issuecomment-415679922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45554&attempt_id=e793db17-5e8f-4fe2-91f6-ebdb8768ea76)

Attempted: nbd

Partial log (click to expand)
```
shrinking /nix/store/cx52m74yi4diq7zglgb7paqyj8h73nm5-nbd-3.18/sbin/nbd-client
shrinking /nix/store/cx52m74yi4diq7zglgb7paqyj8h73nm5-nbd-3.18/bin/nbd-trdump
shrinking /nix/store/cx52m74yi4diq7zglgb7paqyj8h73nm5-nbd-3.18/bin/nbd-server
gzipping man pages under /nix/store/cx52m74yi4diq7zglgb7paqyj8h73nm5-nbd-3.18/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cx52m74yi4diq7zglgb7paqyj8h73nm5-nbd-3.18/bin  /nix/store/cx52m74yi4diq7zglgb7paqyj8h73nm5-nbd-3.18/sbin
patching script interpreter paths in /nix/store/cx52m74yi4diq7zglgb7paqyj8h73nm5-nbd-3.18
checking for references to /build in /nix/store/cx52m74yi4diq7zglgb7paqyj8h73nm5-nbd-3.18...
moving /nix/store/cx52m74yi4diq7zglgb7paqyj8h73nm5-nbd-3.18/sbin/* to /nix/store/cx52m74yi4diq7zglgb7paqyj8h73nm5-nbd-3.18/bin
/nix/store/cx52m74yi4diq7zglgb7paqyj8h73nm5-nbd-3.18
```
