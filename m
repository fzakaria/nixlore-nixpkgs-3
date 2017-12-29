From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: use upstream recommended options
Date: Fri, 29 Dec 2017 04:28:40 +0000
Message-ID: <33107.r85911263@nixpkgs.nixlore.dev>
In-Reply-To: <33107@nixpkgs.nixlore.dev>
References: <33107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33107#pullrequestreview-85911263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
34:45.51 pkgdata: cd ../lib/ && rm -f libicudata.so && ln -s libicudata.so.58.2 libicudata.so
34:45.53 Note: rebuild with "/nix/store/4k5gmqlbmq776sp7p9n6irqa4bqibmar-gnumake-4.2.1/bin/make VERBOSE=1 all-local" to show all compiler parameters.
34:45.54 make[3]: *** [/build/palemoon-src/config/recurse.mk:37: compile] Error 2
34:45.54 make[2]: *** [/build/palemoon-src/config/rules.mk:541: default] Error 2
34:45.54 make[1]: *** [/build/palemoon-src/client.mk:399: realbuild] Error 2
34:45.54 make: *** [client.mk:171: build] Error 2
34:45.55 233 compiler warnings present.
34:45.67 Notification center failed: Install the python dbus module to get a notification when the build finishes.
builder for '/nix/store/mzrv9dpglx22qv0dak4hmfx9719k6yks-palemoon-27.6.2.drv' failed with exit code 2
error: build of '/nix/store/mzrv9dpglx22qv0dak4hmfx9719k6yks-palemoon-27.6.2.drv' failed
```
