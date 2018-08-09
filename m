From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: Add `wrapGAppsHook` for GTK 3
Date: Thu, 09 Aug 2018 09:16:17 +0000
Message-ID: <44645.c411693157@nixpkgs.nixlore.dev>
In-Reply-To: <44645@nixpkgs.nixlore.dev>
References: <44645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44645#issuecomment-411693157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44645&attempt_id=2b814ffb-2b5f-4879-9d1e-420e60de9f03)

Attempted: vim_configurable

Partial log (click to expand)
```
In file included from /nix/store/6w9yw7gqbfv5jd7r252k1r40wn3c9qsm-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/AppKit.h:203:
/nix/store/6w9yw7gqbfv5jd7r252k1r40wn3c9qsm-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h:42:27: warning: 'copy' attribute on property 'image' does not match the property inherited from 'NSCell' [-Wproperty-attribute-mismatch]
@property (copy) NSImage *image;
                          ^
6 warnings and 11 errors generated.
make[1]: *** [Makefile:3260: objects/os_macosx.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-vim_configurable-8.1.0146.drv-0/source/src'
make: *** [Makefile:29: first] Error 2
builder for '/nix/store/zblwf48z9l0pvdkh5blxmr8h6bx0a4j7-vim_configurable-8.1.0146.drv' failed with exit code 2
error: build of '/nix/store/zblwf48z9l0pvdkh5blxmr8h6bx0a4j7-vim_configurable-8.1.0146.drv' failed
```
