From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Clean up platform conditionals
Date: Sat, 24 Feb 2018 08:49:28 +0000
Message-ID: <35450.c368212388@nixpkgs.nixlore.dev>
In-Reply-To: <35450@nixpkgs.nixlore.dev>
References: <35450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35450#issuecomment-368212388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35450&attempt_id=32f07e84-4e81-4486-af7c-47dcf00f0fa0)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/h20bassi7qvmmamn2yfy07f9pqzpk8h9-texlive-core-big.bin-2017.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/0yvdvqbvns5hq8kpm990x8fbb6pl4prr-gtk+-2.24.32.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/lgkrn9a129dwikzpq7qz6sbjr4hr1kys-texlive-combined-2017.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/lk0cnnnc3z08lxn1icm5r4ryzfnv4bx0-dblatex-0.3.10.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zr5v1aq6aq8gac6hhl1a6v8g8nl94f07-gtk-doc-1.25.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/8bm6krb7hc9cisk1g0sij155b48qiwdr-polkit-0.113.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/gqcmdm8gv03irg4yf4p66q2di0pfwdkh-gconf-2.32.4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2pg0c4g81bsv9l8pmvahhbw78qzjjhgs-gnome-vfs-2.24.4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/511l31mnwxji2wgflk1iahy7svrkx966-openjdk-8u172b02.drv’: 3 dependencies couldn't be built
error: build of ‘/nix/store/511l31mnwxji2wgflk1iahy7svrkx966-openjdk-8u172b02.drv’ failed
```
