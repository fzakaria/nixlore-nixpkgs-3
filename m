From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Palemoon: 27.9.2 -> 27.9.4
Date: Tue, 07 Aug 2018 13:53:48 +0000
Message-ID: <44502.c411064119@nixpkgs.nixlore.dev>
In-Reply-To: <44502@nixpkgs.nixlore.dev>
References: <44502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44502#issuecomment-411064119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44502&attempt_id=634243e0-fce3-4dc5-b1d5-db14059d9e57)

Attempted: palemoon

Partial log (click to expand)
```
 9:40.24                                                 ^
 9:42.72 libdom_media_webaudio.a.desc
 9:42.75 make[3]: *** [/build/palemoon-src/config/recurse.mk:37: compile] Error 2
 9:42.75 make[2]: *** [/build/palemoon-src/config/rules.mk:541: default] Error 2
 9:42.75 make[1]: *** [/build/palemoon-src/client.mk:399: realbuild] Error 2
 9:42.75 make: *** [client.mk:171: build] Error 2
 9:42.80 87 compiler warnings present.
 9:42.83 Notification center failed: Install the python dbus module to get a notification when the build finishes.
builder for '/nix/store/v0hsypxa603jikqac44i7xj3xqlk93jw-palemoon-27.9.4.drv' failed with exit code 2
error: build of '/nix/store/v0hsypxa603jikqac44i7xj3xqlk93jw-palemoon-27.9.4.drv' failed
```
