From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discover: init at 5.15.3
Date: Thu, 22 Feb 2018 03:53:42 +0000
Message-ID: <34756.c367559558@nixpkgs.nixlore.dev>
In-Reply-To: <34756@nixpkgs.nixlore.dev>
References: <34756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34756#issuecomment-367559558
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34756&attempt_id=2211143d-1611-485d-987d-a7a08554ca5b)

Partial log (click to expand)
```
shrinking /nix/store/0dl77ksdw2cx8hrw9lgyh159r451s0w1-discover-5.12.2/lib/plasma-discover/libDiscoverCommon.so
shrinking /nix/store/0dl77ksdw2cx8hrw9lgyh159r451s0w1-discover-5.12.2/lib/plasma-discover/libDiscoverNotifiers.so
shrinking /nix/store/0dl77ksdw2cx8hrw9lgyh159r451s0w1-discover-5.12.2/lib/qt-5.10/plugins/discover/kns-backend.so
shrinking /nix/store/0dl77ksdw2cx8hrw9lgyh159r451s0w1-discover-5.12.2/lib/qt-5.10/qml/org/kde/discovernotifier/libDiscoverNotifierDeclarativePlugin.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0dl77ksdw2cx8hrw9lgyh159r451s0w1-discover-5.12.2/lib  /nix/store/0dl77ksdw2cx8hrw9lgyh159r451s0w1-discover-5.12.2/bin 
patching script interpreter paths in /nix/store/0dl77ksdw2cx8hrw9lgyh159r451s0w1-discover-5.12.2
checking for references to /tmp/nix-build-discover-5.12.2.drv-0 in /nix/store/0dl77ksdw2cx8hrw9lgyh159r451s0w1-discover-5.12.2...
postPatchMkspecs
postPatchMkspecs
```
