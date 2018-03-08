From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt-5.qtlocation: fix QTBUG-65654
Date: Thu, 08 Mar 2018 20:53:14 +0000
Message-ID: <36558.c371620701@nixpkgs.nixlore.dev>
In-Reply-To: <36558@nixpkgs.nixlore.dev>
References: <36558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36558#issuecomment-371620701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36558&attempt_id=73892f65-d44f-47b3-a2f0-61d2724356f3)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/hpycm2wjikbvi8rm6wjgxm6ai1a83cwr-qtlocation-5.10.1-dev
postPatchMkspecs
fixQtModulePaths: Fixing module paths in `/nix/store/hpycm2wjikbvi8rm6wjgxm6ai1a83cwr-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_positioning.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/hpycm2wjikbvi8rm6wjgxm6ai1a83cwr-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_location.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/hpycm2wjikbvi8rm6wjgxm6ai1a83cwr-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_positioning_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/hpycm2wjikbvi8rm6wjgxm6ai1a83cwr-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_location_private.pri'...
postPatchMkspecs
postPatchMkspecs
/nix/store/a858sw149h11lb2fwd5q50l28xmiy80z-qtlocation-5.10.1-bin
/nix/store/n6yrrivzfyy0j11fzwcdz2l6966bybhz-qtlocation-5.9.3-bin
```
