From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.16.0 -> 4.17.0
Date: Thu, 14 Jun 2018 14:56:10 +0000
Message-ID: <42009.c397325625@nixpkgs.nixlore.dev>
In-Reply-To: <42009@nixpkgs.nixlore.dev>
References: <42009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42009#issuecomment-397325625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42009&attempt_id=753a16df-20b9-41a3-8fab-c1eec8f68b52)

Attempted: iproute

Partial log (click to expand)
```
shrinking /nix/store/83a63ww85nfgldyaag4rfh5691950gi5-iproute2-4.17.0/sbin/tc
shrinking /nix/store/83a63ww85nfgldyaag4rfh5691950gi5-iproute2-4.17.0/sbin/rtmon
shrinking /nix/store/83a63ww85nfgldyaag4rfh5691950gi5-iproute2-4.17.0/sbin/ip
gzipping man pages under /nix/store/83a63ww85nfgldyaag4rfh5691950gi5-iproute2-4.17.0/share/man/
strip is /nix/store/9izld2rdcq40lvlf6vjvyf2ps9vsn6bp-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/83a63ww85nfgldyaag4rfh5691950gi5-iproute2-4.17.0/lib  /nix/store/83a63ww85nfgldyaag4rfh5691950gi5-iproute2-4.17.0/sbin
patching script interpreter paths in /nix/store/83a63ww85nfgldyaag4rfh5691950gi5-iproute2-4.17.0
checking for references to /build in /nix/store/83a63ww85nfgldyaag4rfh5691950gi5-iproute2-4.17.0...
moving /nix/store/83a63ww85nfgldyaag4rfh5691950gi5-iproute2-4.17.0/sbin/* to /nix/store/83a63ww85nfgldyaag4rfh5691950gi5-iproute2-4.17.0/bin
/nix/store/83a63ww85nfgldyaag4rfh5691950gi5-iproute2-4.17.0
```
