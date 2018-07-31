From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 2.18.20 -> 2.18.22
Date: Tue, 31 Jul 2018 17:18:33 +0000
Message-ID: <44266.c409299515@nixpkgs.nixlore.dev>
In-Reply-To: <44266@nixpkgs.nixlore.dev>
References: <44266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44266#issuecomment-409299515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44266&attempt_id=992ad60e-19b0-443e-984d-a996645afb41)

Attempted: qgis

Partial log (click to expand)
```
 ^~~~~~~~~~~~~~~~~~~~~~~~
/build/qgis-2.18.22/src/gui/../core/qgis.h:507:32: warning: extra ';' [-Wpedantic]
   _Pragma("GCC diagnostic pop");
                                ^
/build/qgis-2.18.22/src/gui/../core/qgsexpression.h:1602:1: note: in expansion of macro 'Q_NOWARN_DEPRECATED_POP'
 Q_NOWARN_DEPRECATED_POP
 ^~~~~~~~~~~~~~~~~~~~~~~
[ 31%] Building CXX object src/gui/CMakeFiles/qgis_gui.dir/editorwidgets/qgsdoublespinbox.cpp.o
building of '/nix/store/abpkqyq9iwyx7mh3k5x0jp10q1w3k7v6-qgis-2.18.22.drv' timed out after 3600 seconds
error: build of '/nix/store/abpkqyq9iwyx7mh3k5x0jp10q1w3k7v6-qgis-2.18.22.drv' failed
```
