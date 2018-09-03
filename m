From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5integration: init at 0.3.5
Date: Mon, 03 Sep 2018 21:02:10 +0000
Message-ID: <46012.c418192458@nixpkgs.nixlore.dev>
In-Reply-To: <46012@nixpkgs.nixlore.dev>
References: <46012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46012#issuecomment-418192458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46012&attempt_id=514cd84c-2746-45fd-91f3-0d4595b61c59)

Attempted: deepin.qt5integration

Partial log (click to expand)
```
shrinking /nix/store/6ylpvw887val3zb4vmqq56jw8nd0knnn-qt5integration-0.3.5/lib/qt-5.11/plugins/iconengines/libdsvgicon.so
shrinking /nix/store/6ylpvw887val3zb4vmqq56jw8nd0knnn-qt5integration-0.3.5/lib/qt-5.11/plugins/platformthemes/libqdeepin.so
shrinking /nix/store/6ylpvw887val3zb4vmqq56jw8nd0knnn-qt5integration-0.3.5/lib/qt-5.11/plugins/styles/libdstyleplugin.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ylpvw887val3zb4vmqq56jw8nd0knnn-qt5integration-0.3.5/lib
patching script interpreter paths in /nix/store/6ylpvw887val3zb4vmqq56jw8nd0knnn-qt5integration-0.3.5
checking for references to /build in /nix/store/6ylpvw887val3zb4vmqq56jw8nd0knnn-qt5integration-0.3.5...
postPatchMkspecs
postPatchMkspecs
/nix/store/6ylpvw887val3zb4vmqq56jw8nd0knnn-qt5integration-0.3.5
```
