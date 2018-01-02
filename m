From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qt5: 5.9.3 -> 5.10.0
Date: Tue, 02 Jan 2018 22:28:30 +0000
Message-ID: <33297.r86261254@nixpkgs.nixlore.dev>
In-Reply-To: <33297@nixpkgs.nixlore.dev>
References: <33297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33297#pullrequestreview-86261254
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
In file included from /nix/store/6fx1x2fzsf03ddrf5lxm5n7f5nnj2jzn-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/AppKit.h:203:
/nix/store/6fx1x2fzsf03ddrf5lxm5n7f5nnj2jzn-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h:42:27: warning: 'copy' attribute on property 'image' does not match the property inherited from 'NSCell' [-Wproperty-attribute-mismatch]
@property (copy) NSImage *image;
                          ^
qcocoawindow.mm:1702:29: error: property 'superview' not found on object of type 'id'
        [window.contentView.superview setNeedsDisplay:YES];
                            ^
11 warnings and 1 error generated.
make[4]: *** [Makefile:7439: .obj/qcocoawindow.o] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-qtbase-5.10.0.drv-0/qtbase-everywhere-src-5.10.0/src/plugins/platforms/cocoa'
make[3]: *** [Makefile:97: sub-cocoa-make_first] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-qtbase-5.10.0.drv-0/qtbase-everywhere-src-5.10.0/src/plugins/platforms'
make[2]: *** [Makefile:103: sub-platforms-make_first] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-qtbase-5.10.0.drv-0/qtbase-everywhere-src-5.10.0/src/plugins'
make[1]: *** [Makefile:722: sub-plugins-make_first] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-qtbase-5.10.0.drv-0/qtbase-everywhere-src-5.10.0/src'
make: *** [Makefile:49: sub-src-make_first] Error 2
builder for '/nix/store/qnmpbd6ahqq9pgc0nsb1l5dy639zfkap-qtbase-5.10.0.drv' failed with exit code 2
```
