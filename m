From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.18 -> 4.19
Date: Sat, 10 Nov 2018 04:03:55 +0000
Message-ID: <50117.c437556394@nixpkgs.nixlore.dev>
In-Reply-To: <50117@nixpkgs.nixlore.dev>
References: <50117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50117#issuecomment-437556394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50117&attempt_id=60799c0a-fe4b-49be-9744-5a034216f8be)

Attempted: ethtool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z4xf3ggiw00h4bzk7hahcbm43i4a06fr-ethtool-4.19
shrinking /nix/store/z4xf3ggiw00h4bzk7hahcbm43i4a06fr-ethtool-4.19/sbin/ethtool
gzipping man pages under /nix/store/z4xf3ggiw00h4bzk7hahcbm43i4a06fr-ethtool-4.19/share/man/
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4xf3ggiw00h4bzk7hahcbm43i4a06fr-ethtool-4.19/sbin
patching script interpreter paths in /nix/store/z4xf3ggiw00h4bzk7hahcbm43i4a06fr-ethtool-4.19
checking for references to /build in /nix/store/z4xf3ggiw00h4bzk7hahcbm43i4a06fr-ethtool-4.19...
moving /nix/store/z4xf3ggiw00h4bzk7hahcbm43i4a06fr-ethtool-4.19/sbin/* to /nix/store/z4xf3ggiw00h4bzk7hahcbm43i4a06fr-ethtool-4.19/bin
/nix/store/z4xf3ggiw00h4bzk7hahcbm43i4a06fr-ethtool-4.19
```
