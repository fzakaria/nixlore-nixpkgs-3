From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-kde-theme: init at 20180512
Date: Tue, 29 May 2018 17:48:06 +0000
Message-ID: <41217.c392872594@nixpkgs.nixlore.dev>
In-Reply-To: <41217@nixpkgs.nixlore.dev>
References: <41217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41217#issuecomment-392872594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41217&attempt_id=6cdcf00b-e7df-48e5-986a-37cfcc404485)

Attempted: adapta-kde-theme

Partial log (click to expand)
```
installing
install flags: SHELL=/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash PREFIX=\$\(out\) install
mkdir -p /nix/store/00iskz6652g26gqz2x0qnyk3lzb4fgbi-adapta-kde-theme-20180512/share
cp -R aurorae color-schemes konsole Kvantum plasma wallpapers yakuake /nix/store/00iskz6652g26gqz2x0qnyk3lzb4fgbi-adapta-kde-theme-20180512/share
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/00iskz6652g26gqz2x0qnyk3lzb4fgbi-adapta-kde-theme-20180512
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/00iskz6652g26gqz2x0qnyk3lzb4fgbi-adapta-kde-theme-20180512
checking for references to /build in /nix/store/00iskz6652g26gqz2x0qnyk3lzb4fgbi-adapta-kde-theme-20180512...
/nix/store/00iskz6652g26gqz2x0qnyk3lzb4fgbi-adapta-kde-theme-20180512
```
