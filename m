From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 18.03.1 -> 18.05
Date: Fri, 11 May 2018 11:24:47 +0000
Message-ID: <40337.c388336931@nixpkgs.nixlore.dev>
In-Reply-To: <40337@nixpkgs.nixlore.dev>
References: <40337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40337#issuecomment-388336931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40337&attempt_id=773a518d-d6b5-46c1-bda3-75c85768e232)

Attempted: mediainfo

Partial log (click to expand)
```
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/jnpdkav7026ccgglf5ifdf5lv90rwk06-mediainfo-18.05/bin'
  /nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash ./libtool   --mode=install /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c mediainfo '/nix/store/jnpdkav7026ccgglf5ifdf5lv90rwk06-mediainfo-18.05/bin'
libtool: install: /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c mediainfo /nix/store/jnpdkav7026ccgglf5ifdf5lv90rwk06-mediainfo-18.05/bin/mediainfo
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/private/tmp/nix-build-mediainfo-18.05.drv-0/MediaInfo/Project/GNU/CLI'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jnpdkav7026ccgglf5ifdf5lv90rwk06-mediainfo-18.05/bin
patching script interpreter paths in /nix/store/jnpdkav7026ccgglf5ifdf5lv90rwk06-mediainfo-18.05
/nix/store/jnpdkav7026ccgglf5ifdf5lv90rwk06-mediainfo-18.05
```
