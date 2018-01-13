From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] palemoon: install icons
Date: Sat, 13 Jan 2018 12:30:02 +0000
Message-ID: <33829.r88656554@nixpkgs.nixlore.dev>
In-Reply-To: <33829@nixpkgs.nixlore.dev>
References: <33829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33829#pullrequestreview-88656554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
33:27.31 pkgdata: cd ../lib/ && rm -f libicudata.so && ln -s libicudata.so.58.2 libicudata.so
33:27.33 Note: rebuild with "/nix/store/nvy3467x048zyr0s771lr0gfq62iijvx-gnumake-4.2.1/bin/make VERBOSE=1 all-local" to show all compiler parameters.
33:27.34 make[3]: *** [/build/palemoon-src/config/recurse.mk:37: compile] Error 2
33:27.34 make[2]: *** [/build/palemoon-src/config/rules.mk:541: default] Error 2
33:27.34 make[1]: *** [/build/palemoon-src/client.mk:399: realbuild] Error 2
33:27.34 make: *** [client.mk:171: build] Error 2
33:27.37 230 compiler warnings present.
33:27.48 Notification center failed: Install the python dbus module to get a notification when the build finishes.
builder for '/nix/store/71qkawp51ryp6hgxwbwiim12bq6sadp7-palemoon-27.6.2.drv' failed with exit code 2
error: build of '/nix/store/71qkawp51ryp6hgxwbwiim12bq6sadp7-palemoon-27.6.2.drv' failed
```
