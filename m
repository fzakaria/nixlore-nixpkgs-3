From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: substitute paths in repo-add
Date: Mon, 10 Sep 2018 12:23:07 +0000
Message-ID: <46462.c419893715@nixpkgs.nixlore.dev>
In-Reply-To: <46462@nixpkgs.nixlore.dev>
References: <46462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46462#issuecomment-419893715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46462&attempt_id=bf65e86f-0f32-42f4-91d6-a1db95b20e0e)

Attempted: pacman

Partial log (click to expand)
```
shrinking /nix/store/dg8ywsk71zxza90pgx3vha147y1y813g-pacman-5.1.1/bin/pacman
shrinking /nix/store/dg8ywsk71zxza90pgx3vha147y1y813g-pacman-5.1.1/bin/pacman-conf
shrinking /nix/store/dg8ywsk71zxza90pgx3vha147y1y813g-pacman-5.1.1/bin/cleanupdelta
shrinking /nix/store/dg8ywsk71zxza90pgx3vha147y1y813g-pacman-5.1.1/lib/libalpm.so.11.0.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dg8ywsk71zxza90pgx3vha147y1y813g-pacman-5.1.1/lib  /nix/store/dg8ywsk71zxza90pgx3vha147y1y813g-pacman-5.1.1/bin
patching script interpreter paths in /nix/store/dg8ywsk71zxza90pgx3vha147y1y813g-pacman-5.1.1
/nix/store/dg8ywsk71zxza90pgx3vha147y1y813g-pacman-5.1.1/share/makepkg/lint_config.sh: interpreter directive changed from "/usr/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/dg8ywsk71zxza90pgx3vha147y1y813g-pacman-5.1.1/bin/makepkg-template: interpreter directive changed from "/usr/bin/perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/dg8ywsk71zxza90pgx3vha147y1y813g-pacman-5.1.1...
```
