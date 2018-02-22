From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discover: init at 5.15.3
Date: Thu, 22 Feb 2018 03:56:13 +0000
Message-ID: <34756.c367559883@nixpkgs.nixlore.dev>
In-Reply-To: <34756@nixpkgs.nixlore.dev>
References: <34756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34756#issuecomment-367559883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34756&attempt_id=747cc39d-82e6-4a42-a934-c1bfcd1c654e)

Partial log (click to expand)
```
shrinking /nix/store/v91f28wc11777yqh9y1pi0k1r23fhpg4-discover-5.12.2/lib/qt-5.10/qml/org/kde/discovernotifier/libDiscoverNotifierDeclarativePlugin.so
shrinking /nix/store/v91f28wc11777yqh9y1pi0k1r23fhpg4-discover-5.12.2/lib/qt-5.10/plugins/discover/kns-backend.so
shrinking /nix/store/v91f28wc11777yqh9y1pi0k1r23fhpg4-discover-5.12.2/lib/plasma-discover/libDiscoverNotifiers.so
shrinking /nix/store/v91f28wc11777yqh9y1pi0k1r23fhpg4-discover-5.12.2/lib/plasma-discover/libDiscoverCommon.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v91f28wc11777yqh9y1pi0k1r23fhpg4-discover-5.12.2/lib  /nix/store/v91f28wc11777yqh9y1pi0k1r23fhpg4-discover-5.12.2/bin
patching script interpreter paths in /nix/store/v91f28wc11777yqh9y1pi0k1r23fhpg4-discover-5.12.2
checking for references to /build in /nix/store/v91f28wc11777yqh9y1pi0k1r23fhpg4-discover-5.12.2...
postPatchMkspecs
postPatchMkspecs
```
