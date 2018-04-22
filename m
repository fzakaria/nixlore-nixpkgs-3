From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: 3.3.13 -> 3.3.14
Date: Sun, 22 Apr 2018 17:59:51 +0000
Message-ID: <39337.c383400124@nixpkgs.nixlore.dev>
In-Reply-To: <39337@nixpkgs.nixlore.dev>
References: <39337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39337#issuecomment-383400124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39337&attempt_id=c407622f-1ace-41b6-abe0-29f0768e7cfe)

Attempted: procps-ng

Partial log (click to expand)
```
shrinking /nix/store/l1psmkc7fy1l28qxnxhz5n2whm2y4hgi-procps-3.3.14/bin/slabtop
shrinking /nix/store/l1psmkc7fy1l28qxnxhz5n2whm2y4hgi-procps-3.3.14/bin/watch
shrinking /nix/store/l1psmkc7fy1l28qxnxhz5n2whm2y4hgi-procps-3.3.14/bin/top
shrinking /nix/store/l1psmkc7fy1l28qxnxhz5n2whm2y4hgi-procps-3.3.14/sbin/sysctl
gzipping man pages under /nix/store/l1psmkc7fy1l28qxnxhz5n2whm2y4hgi-procps-3.3.14/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l1psmkc7fy1l28qxnxhz5n2whm2y4hgi-procps-3.3.14/lib  /nix/store/l1psmkc7fy1l28qxnxhz5n2whm2y4hgi-procps-3.3.14/bin  /nix/store/l1psmkc7fy1l28qxnxhz5n2whm2y4hgi-procps-3.3.14/sbin
patching script interpreter paths in /nix/store/l1psmkc7fy1l28qxnxhz5n2whm2y4hgi-procps-3.3.14
checking for references to /build in /nix/store/l1psmkc7fy1l28qxnxhz5n2whm2y4hgi-procps-3.3.14...
moving /nix/store/l1psmkc7fy1l28qxnxhz5n2whm2y4hgi-procps-3.3.14/sbin/* to /nix/store/l1psmkc7fy1l28qxnxhz5n2whm2y4hgi-procps-3.3.14/bin
```
