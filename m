From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qutebrowser: patch all python scripts
Date: Wed, 12 Sep 2018 03:13:35 +0000
Message-ID: <46556.c420497852@nixpkgs.nixlore.dev>
In-Reply-To: <46556@nixpkgs.nixlore.dev>
References: <46556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46556#issuecomment-420497852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46556&attempt_id=a1e5286e-ce8a-4e59-8c06-d0ea6770158a)

Attempted: qutebrowser

Partial log (click to expand)
```
/build/source/Source/WebCore/platform/qt/ScrollbarThemeQStyle.cpp: In function 'WebCore::ScrollbarPart WebCore::scrollbarPart(const WebCore::QStyleFacade::SubControl&)':
/build/source/Source/WebCore/platform/qt/ScrollbarThemeQStyle.cpp:76:12: warning: enumeration value 'SC_ScrollBarFirst' not handled in switch [-Wswitch]
     switch (sc) {
            ^
/build/source/Source/WebCore/platform/qt/ScrollbarThemeQStyle.cpp:76:12: warning: enumeration value 'SC_ScrollBarLast' not handled in switch [-Wswitch]
/build/source/Source/WebCore/platform/qt/ScrollbarThemeQStyle.cpp:76:12: warning: enumeration value 'SC_ScrollBarGroove' not handled in switch [-Wswitch]
building of '/nix/store/w2mi5hdppz7wn93gc066x6ddclfpdwxa-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/s4v9hgwl1q8hggrpyajlkphdnk3b990z-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m1glxd3xhzxkang4msxyk0xwp3imfjan-qutebrowser-1.4.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/m1glxd3xhzxkang4msxyk0xwp3imfjan-qutebrowser-1.4.2.drv' failed
```
