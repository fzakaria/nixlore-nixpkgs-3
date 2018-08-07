From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Palemoon: 27.9.2 -> 27.9.4
Date: Tue, 07 Aug 2018 14:08:59 +0000
Message-ID: <44502.c411069436@nixpkgs.nixlore.dev>
In-Reply-To: <44502@nixpkgs.nixlore.dev>
References: <44502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44502#issuecomment-411069436
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44502&attempt_id=557dd241-08b3-4b83-af68-30187974bc6b)

Attempted: palemoon

Partial log (click to expand)
```
29:53.98 pkgdata: cd ../lib/ && rm -f libicudata.so && ln -s libicudata.so.58.2 libicudata.so
29:53.99 Note: rebuild with "/nix/store/34x9zwhm2c4s1n8rklsgxc878czxnf26-gnumake-4.2.1/bin/make VERBOSE=1 all-local" to show all compiler parameters.
29:54.01 make[3]: *** [/build/palemoon-src/config/recurse.mk:37: compile] Error 2
29:54.01 make[2]: *** [/build/palemoon-src/config/rules.mk:541: default] Error 2
29:54.01 make[1]: *** [/build/palemoon-src/client.mk:399: realbuild] Error 2
29:54.01 make: *** [client.mk:171: build] Error 2
29:54.01 147 compiler warnings present.
29:54.13 Notification center failed: Install the python dbus module to get a notification when the build finishes.
builder for '/nix/store/jxni18icrjw5r72flaa593w5y8i3bndj-palemoon-27.9.4.drv' failed with exit code 2
error: build of '/nix/store/jxni18icrjw5r72flaa593w5y8i3bndj-palemoon-27.9.4.drv' failed
```
