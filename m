From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 18.03 -> 18.03.1
Date: Fri, 20 Apr 2018 09:41:17 +0000
Message-ID: <39213.c383043934@nixpkgs.nixlore.dev>
In-Reply-To: <39213@nixpkgs.nixlore.dev>
References: <39213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39213#issuecomment-383043934
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39213&attempt_id=950b0a46-df34-4b8d-a6ee-15d0d208574e)

Attempted: mediainfo

Partial log (click to expand)
```
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/6vsp3zk6lnz1m541ak78rggp5m9z2sby-mediainfo-18.03.1/bin'
  /nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash ./libtool   --mode=install /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c mediainfo '/nix/store/6vsp3zk6lnz1m541ak78rggp5m9z2sby-mediainfo-18.03.1/bin'
libtool: install: /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c mediainfo /nix/store/6vsp3zk6lnz1m541ak78rggp5m9z2sby-mediainfo-18.03.1/bin/mediainfo
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/private/tmp/nix-build-mediainfo-18.03.1.drv-0/MediaInfo/Project/GNU/CLI'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6vsp3zk6lnz1m541ak78rggp5m9z2sby-mediainfo-18.03.1/bin
patching script interpreter paths in /nix/store/6vsp3zk6lnz1m541ak78rggp5m9z2sby-mediainfo-18.03.1
/nix/store/6vsp3zk6lnz1m541ak78rggp5m9z2sby-mediainfo-18.03.1
```
