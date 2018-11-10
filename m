From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Sat, 10 Nov 2018 14:46:39 +0000
Message-ID: <49499.c437588799@nixpkgs.nixlore.dev>
In-Reply-To: <49499@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#issuecomment-437588799
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49499&attempt_id=bf4549d6-140b-4c9b-8da4-714e32ce38a0)

Attempted: deepin.deepin-icon-theme

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.dde-api, deepin.dde-daemon, deepin.dde-qt-dbus-factory, deepin.dde-session-ui, deepin.deepin-desktop-base, deepin.deepin-desktop-schemas, deepin.deepin-image-viewer, deepin.deepin-movie-reborn, deepin.deepin-terminal, deepin.dtkcore, deepin.dtkwidget, deepin.go-gir-generator, deepin.go-lib, deepin.qt5dxcb-plugin, deepin.qt5integration, deepin.deepin-gtk-theme, deepin.deepin-wm, deepin.deepin-mutter

Partial log (click to expand)
```

trying https://github.com/linuxdeepin/deepin-icon-theme/archive/15.12.64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   139    0   139    0     0    617      0 --:--:-- --:--:-- --:--:--   615
100 13.1M    0 13.1M    0     0  6662k      0 --:--:--  0:00:02 --:--:-- 8502k
unpacking source archive /private/tmp/nix-build-source.drv-0/15.12.64.tar.gz
fixed-output derivation produced path '/nix/store/mcnrr13xsl2j9l6vz8y8n34flkydv2ss-source' with sha256 hash '0lyc2h7j3isy57gajas2nppgxy839bkf2mhypk8ga2sv2rfxdh7v' instead of the expected hash '0z1yrp6yg2hb67azrbd9ac743jjh83vxdf2j0mmv2lfpd4fqw8qc'
cannot build derivation '/nix/store/w46d9hjszib0a7kwjniklm4p08sngfxx-deepin-icon-theme-15.12.64.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w46d9hjszib0a7kwjniklm4p08sngfxx-deepin-icon-theme-15.12.64.drv' failed
```
