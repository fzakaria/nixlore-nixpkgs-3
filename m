From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5integration: init at 0.3.5
Date: Mon, 03 Sep 2018 21:02:17 +0000
Message-ID: <46012.c418192472@nixpkgs.nixlore.dev>
In-Reply-To: <46012@nixpkgs.nixlore.dev>
References: <46012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46012#issuecomment-418192472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46012&attempt_id=8d4f1786-79a1-436e-9af6-b688f2b93a24)

Attempted: deepin.qt5integration

Partial log (click to expand)
```
shrinking /nix/store/1bkfg0yk4nn4ki85db8365vy61pn7wis-qt5integration-0.3.5/lib/qt-5.11/plugins/platformthemes/libqdeepin.so
shrinking /nix/store/1bkfg0yk4nn4ki85db8365vy61pn7wis-qt5integration-0.3.5/lib/qt-5.11/plugins/iconengines/libdsvgicon.so
shrinking /nix/store/1bkfg0yk4nn4ki85db8365vy61pn7wis-qt5integration-0.3.5/lib/qt-5.11/plugins/styles/libdstyleplugin.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1bkfg0yk4nn4ki85db8365vy61pn7wis-qt5integration-0.3.5/lib
patching script interpreter paths in /nix/store/1bkfg0yk4nn4ki85db8365vy61pn7wis-qt5integration-0.3.5
checking for references to /build in /nix/store/1bkfg0yk4nn4ki85db8365vy61pn7wis-qt5integration-0.3.5...
postPatchMkspecs
postPatchMkspecs
/nix/store/1bkfg0yk4nn4ki85db8365vy61pn7wis-qt5integration-0.3.5
```
