From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.1.0 -> 5.1.1
Date: Wed, 08 Aug 2018 21:16:10 +0000
Message-ID: <44730.c411555114@nixpkgs.nixlore.dev>
In-Reply-To: <44730@nixpkgs.nixlore.dev>
References: <44730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44730#issuecomment-411555114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44730&attempt_id=8f6a8834-6c7a-4397-925c-a38b252b19fd)

Attempted: pacman

Partial log (click to expand)
```
shrinking /nix/store/msrb3qx4xwaqyjk2jvdg4vfjx5pjym3h-pacman-5.1.1/bin/pacman-conf
shrinking /nix/store/msrb3qx4xwaqyjk2jvdg4vfjx5pjym3h-pacman-5.1.1/bin/testpkg
shrinking /nix/store/msrb3qx4xwaqyjk2jvdg4vfjx5pjym3h-pacman-5.1.1/bin/pacman
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/msrb3qx4xwaqyjk2jvdg4vfjx5pjym3h-pacman-5.1.1/lib  /nix/store/msrb3qx4xwaqyjk2jvdg4vfjx5pjym3h-pacman-5.1.1/bin
patching script interpreter paths in /nix/store/msrb3qx4xwaqyjk2jvdg4vfjx5pjym3h-pacman-5.1.1
/nix/store/msrb3qx4xwaqyjk2jvdg4vfjx5pjym3h-pacman-5.1.1/share/makepkg/lint_config.sh: interpreter directive changed from "/usr/bin/bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/msrb3qx4xwaqyjk2jvdg4vfjx5pjym3h-pacman-5.1.1/bin/makepkg-template: interpreter directive changed from "/usr/bin/perl" to "/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/bin/perl"
checking for references to /build in /nix/store/msrb3qx4xwaqyjk2jvdg4vfjx5pjym3h-pacman-5.1.1...
/nix/store/msrb3qx4xwaqyjk2jvdg4vfjx5pjym3h-pacman-5.1.1
```
