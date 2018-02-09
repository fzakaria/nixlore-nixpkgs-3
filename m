From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discover: init at 5.15.3
Date: Fri, 09 Feb 2018 02:07:51 +0000
Message-ID: <34756.c364313076@nixpkgs.nixlore.dev>
In-Reply-To: <34756@nixpkgs.nixlore.dev>
References: <34756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34756#issuecomment-364313076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34756&attempt_id=b91b4699-a461-422d-9b85-8984f3e849f4)

Partial log (click to expand)
```
shrinking /nix/store/188r2a1apnzcx37ga4rg8i6913rdfzz2-discover-5.11.5/bin/plasma-discover
shrinking /nix/store/188r2a1apnzcx37ga4rg8i6913rdfzz2-discover-5.11.5/lib/qt-5.10/qml/org/kde/discovernotifier/libDiscoverNotifierDeclarativePlugin.so
shrinking /nix/store/188r2a1apnzcx37ga4rg8i6913rdfzz2-discover-5.11.5/lib/plasma-discover/libDiscoverNotifiers.so
shrinking /nix/store/188r2a1apnzcx37ga4rg8i6913rdfzz2-discover-5.11.5/lib/plasma-discover/libDiscoverCommon.so
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/188r2a1apnzcx37ga4rg8i6913rdfzz2-discover-5.11.5/lib  /nix/store/188r2a1apnzcx37ga4rg8i6913rdfzz2-discover-5.11.5/bin
patching script interpreter paths in /nix/store/188r2a1apnzcx37ga4rg8i6913rdfzz2-discover-5.11.5
checking for references to /build in /nix/store/188r2a1apnzcx37ga4rg8i6913rdfzz2-discover-5.11.5...
postPatchMkspecs
postPatchMkspecs
```
