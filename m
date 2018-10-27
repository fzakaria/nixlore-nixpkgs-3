From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: include headers in wireshark.dev, to support building wireshark plugins
Date: Sat, 27 Oct 2018 12:29:09 +0000
Message-ID: <49242.c433616215@nixpkgs.nixlore.dev>
In-Reply-To: <49242@nixpkgs.nixlore.dev>
References: <49242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49242#issuecomment-433616215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49242&attempt_id=19e63fe0-7d0d-40a8-be15-ea9d6d2e77db)

Attempted: wireshark

Partial log (click to expand)
```
/nix/store/6nks6k04bbskz4ihkk2499sdicvcz3gc-qtbase-5.9.3-dev/bin/qmake -install qinstall /private/tmp/nix-build-qtdeclarative-5.9.3.drv-0/qtdeclarative-opensource-src-5.9.3/src/qml/compiler/qv4codegen_p.h /nix/store/ssafmc3klz529fxlikywns337biijhvi-qtdeclarative-5.9.3-dev/include/QtQml/5.9.3/QtQml/private/qv4codegen_p.h
/nix/store/6nks6k04bbskz4ihkk2499sdicvcz3gc-qtbase-5.9.3-dev/bin/qmake -install qinstall /private/tmp/nix-build-qtdeclarative-5.9.3.drv-0/qtdeclarative-opensource-src-5.9.3/src/qml/compiler/qv4compilationunitmapper_p.h /nix/store/ssafmc3klz529fxlikywns337biijhvi-qtdeclarative-5.9.3-dev/include/QtQml/5.9.3/QtQml/private/qv4compilationunitmapper_p.h
/nix/store/6nks6k04bbskz4ihkk2499sdicvcz3gc-qtbase-5.9.3-dev/bin/qmake -install qinstall /private/tmp/nix-build-qtdeclarative-5.9.3.drv-0/qtdeclarative-opensource-src-5.9.3/src/qml/compiler/qv4compileddata_p.h /nix/store/ssafmc3klz529fxlikywns337biijhvi-qtdeclarative-5.9.3-dev/include/QtQml/5.9.3/QtQml/private/qv4compileddata_p.h
/nix/store/6nks6k04bbskz4ihkk2499sdicvcz3gc-qtbase-5.9.3-dev/bin/qmake -install qinstall /private/tmp/nix-build-qtdeclarative-5.9.3.drv-0/qtdeclarative-opensource-src-5.9.3/src/qml/compiler/qv4compiler_p.h /nix/store/ssafmc3klz529fxlikywns337biijhvi-qtdeclarative-5.9.3-dev/include/QtQml/5.9.3/QtQml/private/qv4compiler_p.h
/nix/store/6nks6k04bbskz4ihkk2499sdicvcz3gc-qtbase-5.9.3-dev/bin/qmake -install qinstall /private/tmp/nix-build-qtdeclarative-5.9.3.drv-0/qtdeclarative-opensource-src-5.9.3/src/qml/compiler/qv4instr_moth_p.h /nix/store/ssafmc3klz529fxlikywns337biijhvi-qtdeclarative-5.9.3-dev/include/QtQml/5.9.3/QtQml/private/qv4instr_moth_p.h
/nix/store/6nks6k04bbskz4ihkk2499sdicvcz3gc-qtbase-5.9.3-dev/bin/qmake -install qinstall /private/tmp/nix-build-qtdeclarative-5.9.3.drv-0/qtdeclarative-opensource-src-5.9.3/src/qml/compiler/qv4isel_moth_p.h /nix/store/ssafmc3klz529fxlikywns337biijhvi-qtdeclarative-5.9.3-dev/include/QtQml/5.9.3/QtQml/private/qv4isel_moth_p.h
building of '/nix/store/x33q4xyil2449h1xraf3fb6dj6h32id9-qtdeclarative-5.9.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/91k23bkbb5lhzb68r7cr03rgwdv43s2b-qtmultimedia-5.9.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cy3d2hw5fvldj5zw8n7l7vyfsc1zq4a5-wireshark-qt-2.6.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cy3d2hw5fvldj5zw8n7l7vyfsc1zq4a5-wireshark-qt-2.6.4.drv' failed
```
