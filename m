From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 17.12 -> 18.03
Date: Fri, 23 Mar 2018 00:20:25 +0000
Message-ID: <37676.c375499565@nixpkgs.nixlore.dev>
In-Reply-To: <37676@nixpkgs.nixlore.dev>
References: <37676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37676#issuecomment-375499565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37676&attempt_id=da91bc3c-f6d0-4f0c-9397-b53f35cf9086)

Attempted: mediainfo

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/grivg05ynxzpvcaw2qk7720ins79fpxb-mediainfo-18.03/bin'
  /nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash ./libtool   --mode=install /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c mediainfo '/nix/store/grivg05ynxzpvcaw2qk7720ins79fpxb-mediainfo-18.03/bin'
libtool: install: /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c mediainfo /nix/store/grivg05ynxzpvcaw2qk7720ins79fpxb-mediainfo-18.03/bin/mediainfo
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/private/tmp/nix-build-mediainfo-18.03.drv-0/MediaInfo/Project/GNU/CLI'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/grivg05ynxzpvcaw2qk7720ins79fpxb-mediainfo-18.03/bin
patching script interpreter paths in /nix/store/grivg05ynxzpvcaw2qk7720ins79fpxb-mediainfo-18.03
/nix/store/grivg05ynxzpvcaw2qk7720ins79fpxb-mediainfo-18.03
```
