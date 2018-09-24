From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.jool: 3.5.7 -> unstable-20180706
Date: Mon, 24 Sep 2018 18:44:10 +0000
Message-ID: <47284.c424082122@nixpkgs.nixlore.dev>
In-Reply-To: <47284@nixpkgs.nixlore.dev>
References: <47284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47284#issuecomment-424082122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47284&attempt_id=0e81af16-4c80-4875-bb9b-65051ce7c395)

Attempted: linuxPackages_4_9.jool

Partial log (click to expand)
```
make[2]: Leaving directory '/nix/store/qind45v24ggyyh251yjlhgi0xfj8yak6-linux-4.9.128-dev/lib/modules/4.9.128/build'
make[1]: Leaving directory '/build/source/mod/stateful'
make: Leaving directory '/build/source/mod'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pm14sr95gdq8k0m8czqfriyn1k5mfql3-jool-unstable-20180706-4.9.128
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pm14sr95gdq8k0m8czqfriyn1k5mfql3-jool-unstable-20180706-4.9.128/lib
patching script interpreter paths in /nix/store/pm14sr95gdq8k0m8czqfriyn1k5mfql3-jool-unstable-20180706-4.9.128
checking for references to /build in /nix/store/pm14sr95gdq8k0m8czqfriyn1k5mfql3-jool-unstable-20180706-4.9.128...
/nix/store/pm14sr95gdq8k0m8czqfriyn1k5mfql3-jool-unstable-20180706-4.9.128
```
