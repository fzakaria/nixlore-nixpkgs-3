From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.9.0 -> 27.9.1
Date: Fri, 11 May 2018 11:04:39 +0000
Message-ID: <40332.c388333201@nixpkgs.nixlore.dev>
In-Reply-To: <40332@nixpkgs.nixlore.dev>
References: <40332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40332#issuecomment-388333201
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40332&attempt_id=32bc914f-e0d7-4a62-9e02-c5f249019387)

Attempted: palemoon

Partial log (click to expand)
```
 6:01.27      const char *dummy;
 6:01.27                  ^
 6:19.33 make[3]: *** [/build/palemoon-src/config/recurse.mk:37: export] Error 2
 6:19.33 make[2]: *** [/build/palemoon-src/config/rules.mk:541: default] Error 2
 6:19.33 make[1]: *** [/build/palemoon-src/client.mk:399: realbuild] Error 2
 6:19.33 make: *** [client.mk:171: build] Error 2
 6:19.35 38 compiler warnings present.
 6:19.38 Notification center failed: Install the python dbus module to get a notification when the build finishes.
builder for '/nix/store/11v19qxbnn1ml15dfzqv9vxrkqy2qzkf-palemoon-27.9.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/11v19qxbnn1ml15dfzqv9vxrkqy2qzkf-palemoon-27.9.1.drv' failed
```
