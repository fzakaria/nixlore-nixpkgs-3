From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Sun, 14 Oct 2018 19:11:34 +0000
Message-ID: <39125.c429653385@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-429653385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=83e56c80-4c39-424e-97a1-3ef7d3bb3f44)

Attempted: qgis

Partial log (click to expand)
```
 ^~~~~~~~~~~~~~~~~~~~~~~~
/build/qgis-2.18.22/src/providers/wms/../../core/qgis.h:507:32: warning: extra ';' [-Wpedantic]
   _Pragma("GCC diagnostic pop");
                                ^
/build/qgis-2.18.22/src/providers/wms/../../core/qgsexpression.h:1602:1: note: in expansion of macro 'Q_NOWARN_DEPRECATED_POP'
 Q_NOWARN_DEPRECATED_POP
 ^~~~~~~~~~~~~~~~~~~~~~~
[ 46%] Building CXX object src/providers/wms/CMakeFiles/wmsprovider_a.dir/qgswmsconnection.cpp.o
building of '/nix/store/rk2x30pjrgszbw0lqi5ras56zv096idz-qgis-2.18.22.drv' timed out after 3600 seconds
error: build of '/nix/store/rk2x30pjrgszbw0lqi5ras56zv096idz-qgis-2.18.22.drv' failed
```
