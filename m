From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retroarch: 1.6.0 -> 1.7.1
Date: Sat, 03 Mar 2018 08:17:02 +0000
Message-ID: <36237.c370129666@nixpkgs.nixlore.dev>
In-Reply-To: <36237@nixpkgs.nixlore.dev>
References: <36237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36237#issuecomment-370129666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36237&attempt_id=2d0bba53-d09d-441a-bad1-d19beec8a1e6)

Partial log (click to expand)
```
In file included from /nix/store/g94jv2hb0sadznj8dy39vxdvp6cj35z5-CF-osx-10.10.5/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:38:
In file included from /nix/store/lvbg3qxa84bck05k425mj5n4hxx2n60n-Libsystem-osx-10.11.6/include/dispatch/dispatch.h:48:
/nix/store/lvbg3qxa84bck05k425mj5n4hxx2n60n-Libsystem-osx-10.11.6/include/os/object.h:75:9: fatal error: 'objc/NSObject.h' file not found
#import <objc/NSObject.h>
        ^~~~~~~~~~~~~~~~~
1 error generated.
make: *** [Makefile:181: obj-unix/release/frontend/drivers/platform_darwin.o] Error 1
builder for '/nix/store/g4g4b2zhqsjfyd455b8567q3315k7g5n-retroarch-bare-1.7.1.drv' failed with exit code 2
cannot build derivation '/nix/store/bhw7jblgwa4q5wpral1fqsq2f79bf4rq-retroarch-1.7.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bhw7jblgwa4q5wpral1fqsq2f79bf4rq-retroarch-1.7.1.drv' failed
```
