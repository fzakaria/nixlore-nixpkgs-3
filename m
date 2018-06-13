From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.webkitgtk: 2.20.2 -> 2.20.3
Date: Wed, 13 Jun 2018 22:31:26 +0000
Message-ID: <41937.c397108894@nixpkgs.nixlore.dev>
In-Reply-To: <41937@nixpkgs.nixlore.dev>
References: <41937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41937#issuecomment-397108894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41937&attempt_id=3055056b-f783-4d73-8c48-f649f223f979)

Attempted: webkitgtk

Partial log (click to expand)
```
[1421/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSMockCDMFactory.cpp.o
[1422/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSMemoryInfo.cpp.o
[1423/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/platform/mock/mediasource/MockMediaPlayerMediaSource.cpp.o
[1424/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/platform/mock/PlatformSpeechSynthesizerMock.cpp.o
[1425/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/testing/MockGamepadProvider.cpp.o
[1426/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/testing/MockPageOverlay.cpp.o
[1427/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSInternals.cpp.o
[1428/2152] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/testing/MockPageOverlayClient.cpp.o
building of '/nix/store/qkm97gf6iqzq71yq9bx955hsgmsh8vly-webkitgtk-2.20.3.drv' timed out after 1800 seconds
error: build of '/nix/store/qkm97gf6iqzq71yq9bx955hsgmsh8vly-webkitgtk-2.20.3.drv' failed
```
