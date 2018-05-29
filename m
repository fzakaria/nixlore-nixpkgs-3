From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtlocation: enable parallel building
Date: Tue, 29 May 2018 13:42:00 +0000
Message-ID: <41205.c392780869@nixpkgs.nixlore.dev>
In-Reply-To: <41205@nixpkgs.nixlore.dev>
References: <41205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41205#issuecomment-392780869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41205&attempt_id=14dfcd2d-70a9-4fdb-856c-bfba16c7e64e)

Attempted: qt59.qtlocation, qt510.qtlocation

Partial log (click to expand)
```
checking for references to /build in /nix/store/vp6mk10q5qfv68bhh81zckc970q2h0gg-qtlocation-5.10.1-dev...
postPatchMkspecs
fixQtModulePaths: Fixing module paths in `/nix/store/vp6mk10q5qfv68bhh81zckc970q2h0gg-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_location_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/vp6mk10q5qfv68bhh81zckc970q2h0gg-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_location.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/vp6mk10q5qfv68bhh81zckc970q2h0gg-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_positioning_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/vp6mk10q5qfv68bhh81zckc970q2h0gg-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_positioning.pri'...
postPatchMkspecs
postPatchMkspecs
/nix/store/x3m34jfyv8yalg4dpwfkqk8n4lq109b8-qtlocation-5.9.3-bin
/nix/store/sa2jb0pm633h6ji7fryxk1x0v24k8cqx-qtlocation-5.10.1-bin
```
