From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-nm: fix path to mobile broadband provider file
Date: Wed, 01 Aug 2018 13:17:35 +0000
Message-ID: <44302.c409571158@nixpkgs.nixlore.dev>
In-Reply-To: <44302@nixpkgs.nixlore.dev>
References: <44302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44302#issuecomment-409571158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44302&attempt_id=52900ef7-ffbb-41f3-b7b3-6a383566a34f)

Attempted: plasma-nm

Partial log (click to expand)
```
shrinking /nix/store/hmwcqfzg3wraw0yg7qgzpxbc3rvycw3m-plasma-nm-5.13.2/lib/qt-5.11/plugins/libplasmanetworkmanagement_l2tpui.so
shrinking /nix/store/hmwcqfzg3wraw0yg7qgzpxbc3rvycw3m-plasma-nm-5.13.2/lib/qt-5.11/plugins/libplasmanetworkmanagement_vpncui.so
shrinking /nix/store/hmwcqfzg3wraw0yg7qgzpxbc3rvycw3m-plasma-nm-5.13.2/lib/qt-5.11/qml/org/kde/plasma/networkmanagement/libplasmanm_qmlplugins.so
shrinking /nix/store/hmwcqfzg3wraw0yg7qgzpxbc3rvycw3m-plasma-nm-5.13.2/lib/libplasmanm_internal.so
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hmwcqfzg3wraw0yg7qgzpxbc3rvycw3m-plasma-nm-5.13.2/lib
patching script interpreter paths in /nix/store/hmwcqfzg3wraw0yg7qgzpxbc3rvycw3m-plasma-nm-5.13.2
checking for references to /build in /nix/store/hmwcqfzg3wraw0yg7qgzpxbc3rvycw3m-plasma-nm-5.13.2...
postPatchMkspecs
postPatchMkspecs
```
