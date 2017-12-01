From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.9.1 -> 5.9.3
Date: Fri, 01 Dec 2017 16:52:31 +0000
Message-ID: <32100.r80555267@nixpkgs.nixlore.dev>
In-Reply-To: <32100@nixpkgs.nixlore.dev>
References: <32100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32100#pullrequestreview-80555267
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/iycdv3n44xrnd3y0mi2i6h74g13595ba-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/NSWindow.h:307:41: note: property declared here
@property (assign) id<NSWindowDelegate> delegate;
                                        ^
In file included from qcocoaclipboard.mm:40:
In file included from ./qcocoaclipboard.h:47:
In file included from ./qmacclipboard.h:46:
In file included from /nix/store/iycdv3n44xrnd3y0mi2i6h74g13595ba-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/AppKit.h:88:
In file included from /nix/store/iycdv3n44xrnd3y0mi2i6h74g13595ba-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/NSPopUpButton.h:9:
/nix/store/iycdv3n44xrnd3y0mi2i6h74g13595ba-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/NSMenuItemCell.h:65:32: warning: attribute 'readonly' of property 'tag' restricts attribute 'readwrite' of property inherited from 'NSActionCell' [-Wproperty-attribute-mismatch]
@property (readonly) NSInteger tag;
                               ^
qcocoawindow.mm:323:5: error: type arguments cannot be applied to non-parameterized class 'NSEnumerator'
    NSEnumerator<NSWindow*> *windowEnumerator = nullptr;
    ^           ~~~~~~~~~~~
...
make[4]: Leaving directory '/private/tmp/nix-build-qtbase-5.9.3.drv-0/qtbase-opensource-src-5.9.3/src/plugins/platforms/cocoa'
make[3]: *** [Makefile:97: sub-cocoa-make_first] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-qtbase-5.9.3.drv-0/qtbase-opensource-src-5.9.3/src/plugins/platforms'
make[2]: *** [Makefile:102: sub-platforms-make_first] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-qtbase-5.9.3.drv-0/qtbase-opensource-src-5.9.3/src/plugins'
make[1]: *** [Makefile:695: sub-plugins-make_first] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-qtbase-5.9.3.drv-0/qtbase-opensource-src-5.9.3/src'
make: *** [Makefile:49: sub-src-make_first] Error 2
builder for '/nix/store/9197vkq40xbnqkkhcbljv9ysq50xa0r0-qtbase-5.9.3.drv' failed with exit code 2
```
