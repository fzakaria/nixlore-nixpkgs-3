From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cataclysm dda 2018-07-15
Date: Sun, 15 Jul 2018 20:52:04 +0000
Message-ID: <43578.c405117471@nixpkgs.nixlore.dev>
In-Reply-To: <43578@nixpkgs.nixlore.dev>
References: <43578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43578#issuecomment-405117471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43578&attempt_id=915c3997-0b7d-4227-a169-e520d1d294ea)

Attempted: cataclysm-dda-git

Partial log (click to expand)
```
mkdir -p /nix/store/fbjwzhzznqi3ysa00bfnwmmwn14qjmw3-cataclysm-dda-git-2018-07-15/share/locale
LOCALE_DIR=/nix/store/fbjwzhzznqi3ysa00bfnwmmwn14qjmw3-cataclysm-dda-git-2018-07-15/share/locale lang/compile_mo.sh all
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fbjwzhzznqi3ysa00bfnwmmwn14qjmw3-cataclysm-dda-git-2018-07-15
shrinking /nix/store/fbjwzhzznqi3ysa00bfnwmmwn14qjmw3-cataclysm-dda-git-2018-07-15/bin/cataclysm-tiles
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fbjwzhzznqi3ysa00bfnwmmwn14qjmw3-cataclysm-dda-git-2018-07-15/bin
patching script interpreter paths in /nix/store/fbjwzhzznqi3ysa00bfnwmmwn14qjmw3-cataclysm-dda-git-2018-07-15
checking for references to /build in /nix/store/fbjwzhzznqi3ysa00bfnwmmwn14qjmw3-cataclysm-dda-git-2018-07-15...
/nix/store/fbjwzhzznqi3ysa00bfnwmmwn14qjmw3-cataclysm-dda-git-2018-07-15
```
