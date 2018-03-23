From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Fri, 23 Mar 2018 13:25:05 +0000
Message-ID: <37316.c375663714@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-375663714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=84c39204-c3c9-4be0-bbc8-a671b0b36cdb)

Attempted: qutebrowser

Partial log (click to expand)
```
                 ^
rendering/RenderBox.h:588:18: note: overridden virtual function is here
    virtual void styleDidChange(StyleDifference, const RenderStyle* oldStyle);
                 ^
In file included from page/Frame.cpp:79:
In file included from rendering/RenderTableCell.h:'repaintContentRectangle' overrides a member function but is not marked 'override' [-Winconsistent-missing-override]dlib=libc++ -fno-strict-aliasing -O2 -fPIC -std=gnu++11 -fvisibility=hidden -fvisibility-inlines-hidden -fno-exceptions -MMD -D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES=0 -DBUILDING_QT__=1 -DNDEBUG -DENABLE_3D_RENDERING=1 -DENABLE_ACCELERATED_2D_CANVAS=1 -DENABLE_BLOB=1 -DENABLE_CANVAS_PATH=1 -DENABLE_CHANNEL_MESSAGING=1 -DENABLE_CSS_BOX_DECORATION_BREAK=1 -DENABLE_CSS_COMPOSITING=1 -DENABLE_CSS_EXCLUSIONS=1 -DENABLE_CSS_FILTERS=1 -DENABLE_CSS_IMAGE_SET=1 -DENABLE_CSS_REGIONS=1 -DENABLE_CSS_SHAPES=1 -DENABLE_CSS_STICKY_POSITION=1 -DENABLE_CSS_TRANSFORMS_ANIMATIONS_UNPREFIXED=1 -DENABLE_DATALIST_ELEMENT=1 -DENABLE_DETAILS_ELEMENT=1 -DENABLE_DEVICE_ORIENTATION=1 -DENABLE_DOWNLOAD_ATTRIBUTE=1 -DENABLE_FAST_MOBILE_SCROLLING=1 -DENABLE_FILTERS=1 -DENABLE_FTPDIR=1 -DENABLE_FULLSCREEN_API=1 -DENABLE_GEOLOCATION=1 -DENABLE_GESTURE_EVENTS=1 -DENABLE_ICONDATABASE=1 -DENABLE_IFRAME_SEAMLESS=1 -DENABLE_INDEXED_DATABASE=1 -DENABLE_INPUT_TYPE_COLOR=1 -DENABLE_INSPECTOR=1 -DENABLE_INSPECTOR_SER
building of '/nix/store/w08s8b5cf3kvx3kh38wvdi13c9hfsnql-qtwebkit-5.9.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/xf4hnajr28n8m2wy8gk044p7z475ck1k-python3.6-PyQt-5.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4xc6y0rhmk8wrsw5dadqp12fr3rgq40a-qutebrowser-1.2.0.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4xc6y0rhmk8wrsw5dadqp12fr3rgq40a-qutebrowser-1.2.0.drv' failed
```
