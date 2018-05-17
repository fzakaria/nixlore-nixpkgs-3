From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duperemove: 0.10 -> 0.11
Date: Thu, 17 May 2018 15:43:09 +0000
Message-ID: <40684.c389912722@nixpkgs.nixlore.dev>
In-Reply-To: <40684@nixpkgs.nixlore.dev>
References: <40684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40684#issuecomment-389912722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40684&attempt_id=33e02a4d-a83f-471c-b5ab-e03829c2725f)

Attempted: duperemove

Partial log (click to expand)
```
shrinking /nix/store/mcgis270lv4waah1f68insh0n8j7ja52-duperemove-0.11/sbin/btrfs-extent-same
shrinking /nix/store/mcgis270lv4waah1f68insh0n8j7ja52-duperemove-0.11/sbin/duperemove
shrinking /nix/store/mcgis270lv4waah1f68insh0n8j7ja52-duperemove-0.11/sbin/show-shared-extents
gzipping man pages under /nix/store/mcgis270lv4waah1f68insh0n8j7ja52-duperemove-0.11/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mcgis270lv4waah1f68insh0n8j7ja52-duperemove-0.11/sbin
patching script interpreter paths in /nix/store/mcgis270lv4waah1f68insh0n8j7ja52-duperemove-0.11
checking for references to /build in /nix/store/mcgis270lv4waah1f68insh0n8j7ja52-duperemove-0.11...
moving /nix/store/mcgis270lv4waah1f68insh0n8j7ja52-duperemove-0.11/sbin/* to /nix/store/mcgis270lv4waah1f68insh0n8j7ja52-duperemove-0.11/bin
/nix/store/mcgis270lv4waah1f68insh0n8j7ja52-duperemove-0.11
```
