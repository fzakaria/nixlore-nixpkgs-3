From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] uclibc: Bump and clean
Date: Thu, 10 May 2018 06:02:32 +0000
Message-ID: <40268.c387960786@nixpkgs.nixlore.dev>
In-Reply-To: <40268@nixpkgs.nixlore.dev>
References: <40268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40268#issuecomment-387960786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40268&attempt_id=8f1a0a0f-cb1c-48e3-9a28-94ec7542fd41)

Attempted: uclibc, xbursttools

Partial log (click to expand)
```
shrinking /nix/store/5hzcwq4723dg3wws030gz4qd5l1d2ggp-xburst-tools-2011-12-26/bin/xbboot
shrinking /nix/store/5hzcwq4723dg3wws030gz4qd5l1d2ggp-xburst-tools-2011-12-26/bin/usbboot
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5hzcwq4723dg3wws030gz4qd5l1d2ggp-xburst-tools-2011-12-26/bin
mipsel-unknown-linux-uclibc-strip is /nix/store/mckf0ph6ykfhplbvb8zz8q4v0ykbvp6k-mipsel-unknown-linux-uclibc-binutils-2.30/bin/mipsel-unknown-linux-uclibc-strip
stripping (with command mipsel-unknown-linux-uclibc-strip and flags -S) in /nix/store/5hzcwq4723dg3wws030gz4qd5l1d2ggp-xburst-tools-2011-12-26/bin
patching script interpreter paths in /nix/store/5hzcwq4723dg3wws030gz4qd5l1d2ggp-xburst-tools-2011-12-26
checking for references to /build in /nix/store/5hzcwq4723dg3wws030gz4qd5l1d2ggp-xburst-tools-2011-12-26...
/nix/store/gaglw9xlw37rsi4dwd6kda4mjkfs1nqv-uclibc-ng-1.0.30
/nix/store/5hzcwq4723dg3wws030gz4qd5l1d2ggp-xburst-tools-2011-12-26
```
