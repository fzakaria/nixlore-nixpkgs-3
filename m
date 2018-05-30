From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.0.2 -> 5.1.0
Date: Wed, 30 May 2018 23:44:09 +0000
Message-ID: <41275.c393354286@nixpkgs.nixlore.dev>
In-Reply-To: <41275@nixpkgs.nixlore.dev>
References: <41275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41275#issuecomment-393354286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41275&attempt_id=20c8d87f-1bf1-4c10-97c7-87a69b71663e)

Attempted: pacman

Partial log (click to expand)
```
shrinking /nix/store/44pv24nfam3g22cllhw3rxdqfxbspahp-pacman-5.1.0/bin/testpkg
shrinking /nix/store/44pv24nfam3g22cllhw3rxdqfxbspahp-pacman-5.1.0/bin/vercmp
shrinking /nix/store/44pv24nfam3g22cllhw3rxdqfxbspahp-pacman-5.1.0/lib/libalpm.so.11.0.0
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/44pv24nfam3g22cllhw3rxdqfxbspahp-pacman-5.1.0/lib  /nix/store/44pv24nfam3g22cllhw3rxdqfxbspahp-pacman-5.1.0/bin
patching script interpreter paths in /nix/store/44pv24nfam3g22cllhw3rxdqfxbspahp-pacman-5.1.0
/nix/store/44pv24nfam3g22cllhw3rxdqfxbspahp-pacman-5.1.0/bin/makepkg-template: interpreter directive changed from "/usr/bin/perl" to "/nix/store/0cicmg6kkz0r056kxhcfwgmf4wjr3ham-perl-5.24.3/bin/perl"
/nix/store/44pv24nfam3g22cllhw3rxdqfxbspahp-pacman-5.1.0/share/makepkg/lint_config.sh: interpreter directive changed from "/usr/bin/bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/44pv24nfam3g22cllhw3rxdqfxbspahp-pacman-5.1.0...
/nix/store/44pv24nfam3g22cllhw3rxdqfxbspahp-pacman-5.1.0
```
