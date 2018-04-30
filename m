From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.8.3 -> 27.9.0
Date: Mon, 30 Apr 2018 21:20:28 +0000
Message-ID: <39750.c385532488@nixpkgs.nixlore.dev>
In-Reply-To: <39750@nixpkgs.nixlore.dev>
References: <39750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39750#issuecomment-385532488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39750&attempt_id=105fabd0-e339-45d8-9d90-f1a363b25664)

Attempted: palemoon

Partial log (click to expand)
```
10:55.19      const char *dummy;
10:55.19                  ^
12:28.62 make[3]: *** [/build/palemoon-src/config/recurse.mk:37: export] Error 2
12:28.62 make[2]: *** [/build/palemoon-src/config/rules.mk:541: default] Error 2
12:28.62 make[1]: *** [/build/palemoon-src/client.mk:399: realbuild] Error 2
12:28.62 make: *** [client.mk:171: build] Error 2
12:28.64 38 compiler warnings present.
12:28.70 Notification center failed: Install the python dbus module to get a notification when the build finishes.
builder for '/nix/store/nxcqd0psfca5nzjznn0mgmakpsb512i5-palemoon-27.9.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/nxcqd0psfca5nzjznn0mgmakpsb512i5-palemoon-27.9.0.drv' failed
```
