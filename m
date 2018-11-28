From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aminal: init at 0.7.4
Date: Wed, 28 Nov 2018 05:25:17 +0000
Message-ID: <51163.c442324267@nixpkgs.nixlore.dev>
In-Reply-To: <51163@nixpkgs.nixlore.dev>
References: <51163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51163#issuecomment-442324267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51163&attempt_id=8476f2dc-a344-4c09-946d-6d67ad84c886)

Attempted: aminal

Partial log (click to expand)
```
In file included from ./glfw/src/internal.h:165:
./glfw/src/cocoa_platform.h:34:9: fatal error: 'Carbon/Carbon.h' file not found
#import <Carbon/Carbon.h>
        ^~~~~~~~~~~~~~~~~
1 error generated.
# github.com/liamg/aminal/vendor/github.com/go-gl/gl/all-core/gl
ld: framework not found OpenGL
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
builder for '/nix/store/n3ry4q8wd1pyxjy2s2xfljsxj36g10ll-aminal-0.7.4.drv' failed with exit code 5
error: build of '/nix/store/n3ry4q8wd1pyxjy2s2xfljsxj36g10ll-aminal-0.7.4.drv' failed
```
