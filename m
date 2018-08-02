From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda-git: fix desktop launcher installation
Date: Thu, 02 Aug 2018 18:21:19 +0000
Message-ID: <44364.c410021826@nixpkgs.nixlore.dev>
In-Reply-To: <44364@nixpkgs.nixlore.dev>
References: <44364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44364#issuecomment-410021826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44364&attempt_id=20bafa0f-b739-47de-a71e-9825f4796552)

Attempted: cataclysm-dda-git

Partial log (click to expand)
```
mkdir -p /nix/store/2xxv7r0mf7qgl4rsbn1503kyy2k43vjk-cataclysm-dda-git-2018-07-15/share/locale
LOCALE_DIR=/nix/store/2xxv7r0mf7qgl4rsbn1503kyy2k43vjk-cataclysm-dda-git-2018-07-15/share/locale lang/compile_mo.sh all
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2xxv7r0mf7qgl4rsbn1503kyy2k43vjk-cataclysm-dda-git-2018-07-15
shrinking /nix/store/2xxv7r0mf7qgl4rsbn1503kyy2k43vjk-cataclysm-dda-git-2018-07-15/bin/cataclysm-tiles
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2xxv7r0mf7qgl4rsbn1503kyy2k43vjk-cataclysm-dda-git-2018-07-15/bin
patching script interpreter paths in /nix/store/2xxv7r0mf7qgl4rsbn1503kyy2k43vjk-cataclysm-dda-git-2018-07-15
checking for references to /build in /nix/store/2xxv7r0mf7qgl4rsbn1503kyy2k43vjk-cataclysm-dda-git-2018-07-15...
/nix/store/2xxv7r0mf7qgl4rsbn1503kyy2k43vjk-cataclysm-dda-git-2018-07-15
```
