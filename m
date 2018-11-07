From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtbase: add cf-private on darwin
Date: Wed, 07 Nov 2018 00:59:03 +0000
Message-ID: <49845.c436465192@nixpkgs.nixlore.dev>
In-Reply-To: <49845@nixpkgs.nixlore.dev>
References: <49845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49845#issuecomment-436465192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49845&attempt_id=4afb6575-bcd9-4124-b381-e8a021b8fd93)

Attempted: qt5.qtbase

Partial log (click to expand)
```
Removing empty /nix/store/r0m53mbrcqdfgxdf5lmkzs9zqs9f1nhk-qtbase-5.11.1/bin/ and (possibly) its parents
Moving /nix/store/63j8dna2ididnvgbr3yqg2wly6xjykng-qtbase-5.11.1-bin/bin/uic to /nix/store/408498p1hy95n63i9b1nyg5nqbf0adi5-qtbase-5.11.1-dev/bin/uic
rmdir: failed to remove '/nix/store/63j8dna2ididnvgbr3yqg2wly6xjykng-qtbase-5.11.1-bin/bin': Directory not empty
updateToolPath: Updating `/nix/store/63j8dna2ididnvgbr3yqg2wly6xjykng-qtbase-5.11.1-bin/bin/moc' in `/nix/store/408498p1hy95n63i9b1nyg5nqbf0adi5-qtbase-5.11.1-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/63j8dna2ididnvgbr3yqg2wly6xjykng-qtbase-5.11.1-bin/bin/qmake' in `/nix/store/408498p1hy95n63i9b1nyg5nqbf0adi5-qtbase-5.11.1-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/63j8dna2ididnvgbr3yqg2wly6xjykng-qtbase-5.11.1-bin/bin/rcc' in `/nix/store/408498p1hy95n63i9b1nyg5nqbf0adi5-qtbase-5.11.1-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/63j8dna2ididnvgbr3yqg2wly6xjykng-qtbase-5.11.1-bin/bin/uic' in `/nix/store/408498p1hy95n63i9b1nyg5nqbf0adi5-qtbase-5.11.1-dev/lib/cmake/Qt5Widgets/Qt5WidgetsConfigExtras.cmake\'...
Moving /nix/store/63j8dna2ididnvgbr3yqg2wly6xjykng-qtbase-5.11.1-bin/bin to /nix/store/408498p1hy95n63i9b1nyg5nqbf0adi5-qtbase-5.11.1-dev/bin
rmdir: failed to remove '/nix/store/63j8dna2ididnvgbr3yqg2wly6xjykng-qtbase-5.11.1-bin': Directory not empty
/nix/store/63j8dna2ididnvgbr3yqg2wly6xjykng-qtbase-5.11.1-bin
```
