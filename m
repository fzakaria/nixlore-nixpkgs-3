From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: 0.8.2 -> 0.8.3
Date: Mon, 12 Mar 2018 11:51:00 +0000
Message-ID: <36849.c372284087@nixpkgs.nixlore.dev>
In-Reply-To: <36849@nixpkgs.nixlore.dev>
References: <36849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36849#issuecomment-372284087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36849&attempt_id=ff143b9b-53b8-470c-b9f9-c51b96d4ad09)

Attempted: nftables

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-nftables-0.8.3.drv-0/nftables-0.8.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xddn4x19bl8dmyawknmz2ajwqx50dsxy-nftables-0.8.3
shrinking /nix/store/xddn4x19bl8dmyawknmz2ajwqx50dsxy-nftables-0.8.3/sbin/nft
gzipping man pages under /nix/store/xddn4x19bl8dmyawknmz2ajwqx50dsxy-nftables-0.8.3/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xddn4x19bl8dmyawknmz2ajwqx50dsxy-nftables-0.8.3/sbin 
patching script interpreter paths in /nix/store/xddn4x19bl8dmyawknmz2ajwqx50dsxy-nftables-0.8.3
checking for references to /tmp/nix-build-nftables-0.8.3.drv-0 in /nix/store/xddn4x19bl8dmyawknmz2ajwqx50dsxy-nftables-0.8.3...
moving /nix/store/xddn4x19bl8dmyawknmz2ajwqx50dsxy-nftables-0.8.3/sbin/* to /nix/store/xddn4x19bl8dmyawknmz2ajwqx50dsxy-nftables-0.8.3/bin
```
