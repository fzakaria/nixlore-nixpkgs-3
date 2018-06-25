From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.11.0 -> 5.11.1
Date: Mon, 25 Jun 2018 16:41:51 +0000
Message-ID: <42351.c400017503@nixpkgs.nixlore.dev>
In-Reply-To: <42351@nixpkgs.nixlore.dev>
References: <42351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42351#issuecomment-400017503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42351&attempt_id=d79ae778-eab9-49bc-a695-cd4abfcb2676)

Attempted: qt511.qtbase

Partial log (click to expand)
```
Removing empty /nix/store/rikx45wan2gqq5r3crnnigp4bprf6p5w-qtbase-5.11.1/bin/ and (possibly) its parents
Moving /nix/store/bicax3za35i1swvqjbbzydzg5jwcl4nf-qtbase-5.11.1-bin/bin/uic to /nix/store/8cn9r3kgswxj03bz3hwfj4dwi61l3mwr-qtbase-5.11.1-dev/bin/uic
rmdir: failed to remove '/nix/store/bicax3za35i1swvqjbbzydzg5jwcl4nf-qtbase-5.11.1-bin/bin': Directory not empty
updateToolPath: Updating `/nix/store/bicax3za35i1swvqjbbzydzg5jwcl4nf-qtbase-5.11.1-bin/bin/moc' in `/nix/store/8cn9r3kgswxj03bz3hwfj4dwi61l3mwr-qtbase-5.11.1-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/bicax3za35i1swvqjbbzydzg5jwcl4nf-qtbase-5.11.1-bin/bin/qmake' in `/nix/store/8cn9r3kgswxj03bz3hwfj4dwi61l3mwr-qtbase-5.11.1-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/bicax3za35i1swvqjbbzydzg5jwcl4nf-qtbase-5.11.1-bin/bin/rcc' in `/nix/store/8cn9r3kgswxj03bz3hwfj4dwi61l3mwr-qtbase-5.11.1-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/bicax3za35i1swvqjbbzydzg5jwcl4nf-qtbase-5.11.1-bin/bin/uic' in `/nix/store/8cn9r3kgswxj03bz3hwfj4dwi61l3mwr-qtbase-5.11.1-dev/lib/cmake/Qt5Widgets/Qt5WidgetsConfigExtras.cmake\'...
Moving /nix/store/bicax3za35i1swvqjbbzydzg5jwcl4nf-qtbase-5.11.1-bin/bin to /nix/store/8cn9r3kgswxj03bz3hwfj4dwi61l3mwr-qtbase-5.11.1-dev/bin
rmdir: failed to remove '/nix/store/bicax3za35i1swvqjbbzydzg5jwcl4nf-qtbase-5.11.1-bin': Directory not empty
/nix/store/bicax3za35i1swvqjbbzydzg5jwcl4nf-qtbase-5.11.1-bin
```
