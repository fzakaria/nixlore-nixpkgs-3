From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] darwin cf-private fixes
Date: Thu, 08 Nov 2018 00:07:28 +0000
Message-ID: <49880.c436824243@nixpkgs.nixlore.dev>
In-Reply-To: <49880@nixpkgs.nixlore.dev>
References: <49880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49880#issuecomment-436824243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49880&attempt_id=324668b8-cf46-4b6d-92ea-f9d8d6dbbb03)

Attempted: alacritty, darwin.trash, emacs25, emacsMacport, fltk, glfw, keybase, libui, noti, opencv

Partial log (click to expand)
```
/nix/store/0h73q9qx1iq6sy8g7hd1vxx2mjnci0sd-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:253:9: note: macro 'NS_DEPRECATED' defined here
#define NS_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep, ...) CF_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep, __VA_ARGS__)
        ^
In file included from /tmp/nix-build-libui-3.1a.drv-0/libui-6ebdc96/darwin/util.m:2:
In file included from /tmp/nix-build-libui-3.1a.drv-0/libui-6ebdc96/darwin/uipriv_darwin.h:4:
In file included from /nix/store/89ghqmf8kph6pn66vj7crkp6ixaqc0y5-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/0h73q9qx1iq6sy8g7hd1vxx2mjnci0sd-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:74:
In file included from /nix/store/0h73q9qx1iq6sy8g7hd1vxx2mjnci0sd-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSURL.h:9:
building of '/nix/store/8z7z5bx8kjxfn016dfa2avpd72qiala3-libui-3.1a.drv' timed out after 3600 seconds
error: build of '/nix/store/8z7z5bx8kjxfn016dfa2avpd72qiala3-libui-3.1a.drv' failed
```
