From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo-gui: 18.03.1 -> 18.05
Date: Fri, 11 May 2018 11:30:59 +0000
Message-ID: <40338.c388338080@nixpkgs.nixlore.dev>
In-Reply-To: <40338@nixpkgs.nixlore.dev>
References: <40338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40338#issuecomment-388338080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40338&attempt_id=e1e8f724-4671-462d-baf5-e8da0da598df)

Attempted: mediainfo-gui

Partial log (click to expand)
```
make[2]: Leaving directory '/build/MediaInfo/Project/GNU/GUI'
make[1]: Leaving directory '/build/MediaInfo/Project/GNU/GUI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/363ic3b934sbz1idik9gkym4m05vzz77-mediainfo-gui-18.05
shrinking /nix/store/363ic3b934sbz1idik9gkym4m05vzz77-mediainfo-gui-18.05/bin/mediainfo-gui
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/363ic3b934sbz1idik9gkym4m05vzz77-mediainfo-gui-18.05/bin
patching script interpreter paths in /nix/store/363ic3b934sbz1idik9gkym4m05vzz77-mediainfo-gui-18.05
checking for references to /build in /nix/store/363ic3b934sbz1idik9gkym4m05vzz77-mediainfo-gui-18.05...
/nix/store/363ic3b934sbz1idik9gkym4m05vzz77-mediainfo-gui-18.05
```
