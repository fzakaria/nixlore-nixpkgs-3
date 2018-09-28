From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roccat-tools and libgaminggear dependency
Date: Fri, 28 Sep 2018 20:12:08 +0000
Message-ID: <47493.c425552616@nixpkgs.nixlore.dev>
In-Reply-To: <47493@nixpkgs.nixlore.dev>
References: <47493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47493#issuecomment-425552616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47493&attempt_id=51283c6a-8116-44f0-9a9a-87e748772766)

Attempted: libgaminggear

The following builds were skipped because they don't evaluate on x86_64-darwin: roccat-tools

Partial log (click to expand)
```
ld: framework not found CoreServices
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:1131: libcanberra-pulse.la] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-libcanberra-0.30.drv-0/libcanberra-0.30/src'
make[1]: *** [Makefile:546: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libcanberra-0.30.drv-0/libcanberra-0.30'
make: *** [Makefile:408: all] Error 2
builder for '/nix/store/j32rjk9x1q5czx26la18b64l17634j21-libcanberra-0.30.drv' failed with exit code 2
cannot build derivation '/nix/store/59wzg69dvrpl23g0wm77a4v1vd5nfxsr-libgaminggear-0.15.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/59wzg69dvrpl23g0wm77a4v1vd5nfxsr-libgaminggear-0.15.1.drv' failed
```
