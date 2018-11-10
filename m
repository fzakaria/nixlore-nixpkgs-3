From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.18 -> 4.19
Date: Sat, 10 Nov 2018 04:03:25 +0000
Message-ID: <50117.c437556367@nixpkgs.nixlore.dev>
In-Reply-To: <50117@nixpkgs.nixlore.dev>
References: <50117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50117#issuecomment-437556367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50117&attempt_id=50f2bf88-de85-442b-a488-603b178098db)

Attempted: ethtool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rfkkqp2ldxqwv4yzf7cm3n3n28c49avj-ethtool-4.19
shrinking /nix/store/rfkkqp2ldxqwv4yzf7cm3n3n28c49avj-ethtool-4.19/sbin/ethtool
gzipping man pages under /nix/store/rfkkqp2ldxqwv4yzf7cm3n3n28c49avj-ethtool-4.19/share/man/
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rfkkqp2ldxqwv4yzf7cm3n3n28c49avj-ethtool-4.19/sbin
patching script interpreter paths in /nix/store/rfkkqp2ldxqwv4yzf7cm3n3n28c49avj-ethtool-4.19
checking for references to /build in /nix/store/rfkkqp2ldxqwv4yzf7cm3n3n28c49avj-ethtool-4.19...
moving /nix/store/rfkkqp2ldxqwv4yzf7cm3n3n28c49avj-ethtool-4.19/sbin/* to /nix/store/rfkkqp2ldxqwv4yzf7cm3n3n28c49avj-ethtool-4.19/bin
/nix/store/rfkkqp2ldxqwv4yzf7cm3n3n28c49avj-ethtool-4.19
```
