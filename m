From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enhanced-ctorrent: fix CVE-2009-1759
Date: Sun, 22 Apr 2018 21:42:03 +0000
Message-ID: <39311.c383414626@nixpkgs.nixlore.dev>
In-Reply-To: <39311@nixpkgs.nixlore.dev>
References: <39311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39311#issuecomment-383414626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39311&attempt_id=918d1c45-6514-4705-a2aa-58cd47562abd)

Attempted: enhanced-ctorrent

Partial log (click to expand)
```
make[1]: Entering directory '/private/tmp/nix-build-enhanced-ctorrent.drv-0/ctorrent-dnh3.3.2'
test -z "/nix/store/wcn76520vav5vypjwwhv631jg6wnmkr2-enhanced-ctorrent/bin" || mkdir -p -- "/nix/store/wcn76520vav5vypjwwhv631jg6wnmkr2-enhanced-ctorrent/bin"
  /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c 'ctorrent' '/nix/store/wcn76520vav5vypjwwhv631jg6wnmkr2-enhanced-ctorrent/bin/ctorrent'
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/private/tmp/nix-build-enhanced-ctorrent.drv-0/ctorrent-dnh3.3.2'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wcn76520vav5vypjwwhv631jg6wnmkr2-enhanced-ctorrent/bin
patching script interpreter paths in /nix/store/wcn76520vav5vypjwwhv631jg6wnmkr2-enhanced-ctorrent
/nix/store/wcn76520vav5vypjwwhv631jg6wnmkr2-enhanced-ctorrent
```
