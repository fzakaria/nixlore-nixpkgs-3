From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: install pkg_config files on darwin
Date: Fri, 23 Feb 2018 23:54:28 +0000
Message-ID: <35349.c368173096@nixpkgs.nixlore.dev>
In-Reply-To: <35349@nixpkgs.nixlore.dev>
References: <35349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35349#issuecomment-368173096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35349&attempt_id=cd5fe369-5102-4be4-b6d2-d384cc0006c6)

Partial log (click to expand)
```
Removing empty /nix/store/dsz2nkhvj0k1pfkqw93577wb1ifkwza7-qtbase-5.10.0/bin/ and (possibly) its parents
Moving /nix/store/m3ayfkhn83w1dghzacmypm2xx7zp5akz-qtbase-5.10.0-bin/bin/uic to /nix/store/vhva9x7j147wypk2kdxvdk7j21kh6i2r-qtbase-5.10.0-dev/bin/uic
rmdir: failed to remove '/nix/store/m3ayfkhn83w1dghzacmypm2xx7zp5akz-qtbase-5.10.0-bin/bin': Directory not empty
updateToolPath: Updating `/nix/store/m3ayfkhn83w1dghzacmypm2xx7zp5akz-qtbase-5.10.0-bin/bin/uic' in `/nix/store/vhva9x7j147wypk2kdxvdk7j21kh6i2r-qtbase-5.10.0-dev/lib/cmake/Qt5Widgets/Qt5WidgetsConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/m3ayfkhn83w1dghzacmypm2xx7zp5akz-qtbase-5.10.0-bin/bin/moc' in `/nix/store/vhva9x7j147wypk2kdxvdk7j21kh6i2r-qtbase-5.10.0-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/m3ayfkhn83w1dghzacmypm2xx7zp5akz-qtbase-5.10.0-bin/bin/qmake' in `/nix/store/vhva9x7j147wypk2kdxvdk7j21kh6i2r-qtbase-5.10.0-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/m3ayfkhn83w1dghzacmypm2xx7zp5akz-qtbase-5.10.0-bin/bin/rcc' in `/nix/store/vhva9x7j147wypk2kdxvdk7j21kh6i2r-qtbase-5.10.0-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
Moving /nix/store/m3ayfkhn83w1dghzacmypm2xx7zp5akz-qtbase-5.10.0-bin/bin to /nix/store/vhva9x7j147wypk2kdxvdk7j21kh6i2r-qtbase-5.10.0-dev/bin
rmdir: failed to remove '/nix/store/m3ayfkhn83w1dghzacmypm2xx7zp5akz-qtbase-5.10.0-bin': Directory not empty
/nix/store/m3ayfkhn83w1dghzacmypm2xx7zp5akz-qtbase-5.10.0-bin
```
