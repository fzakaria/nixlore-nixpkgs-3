From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.52 -> 0.1.54
Date: Thu, 09 Aug 2018 03:27:01 +0000
Message-ID: <44804.c411624832@nixpkgs.nixlore.dev>
In-Reply-To: <44804@nixpkgs.nixlore.dev>
References: <44804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44804#issuecomment-411624832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44804&attempt_id=bc86842a-f0fd-4083-963f-9070ecae7830)

Attempted: babl

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/gv40kn2pfzwmqzwlinl18qr3464xs83m-coreutils-8.29/bin/mkdir -p '/nix/store/brg9pn3nwnhnv2c2ma0fn3snfkd4fi2p-babl-0.1.54/lib/pkgconfig'
 /nix/store/gv40kn2pfzwmqzwlinl18qr3464xs83m-coreutils-8.29/bin/install -c -m 644 babl.pc '/nix/store/brg9pn3nwnhnv2c2ma0fn3snfkd4fi2p-babl-0.1.54/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-babl-0.1.54.drv-0/babl-0.1.54'
make[1]: Leaving directory '/private/tmp/nix-build-babl-0.1.54.drv-0/babl-0.1.54'
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/brg9pn3nwnhnv2c2ma0fn3snfkd4fi2p-babl-0.1.54/lib
patching script interpreter paths in /nix/store/brg9pn3nwnhnv2c2ma0fn3snfkd4fi2p-babl-0.1.54
/nix/store/brg9pn3nwnhnv2c2ma0fn3snfkd4fi2p-babl-0.1.54
```
