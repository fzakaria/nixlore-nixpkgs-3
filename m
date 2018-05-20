From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.9.1 -> 27.9.2
Date: Sun, 20 May 2018 22:12:25 +0000
Message-ID: <40838.c390516787@nixpkgs.nixlore.dev>
In-Reply-To: <40838@nixpkgs.nixlore.dev>
References: <40838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40838#issuecomment-390516787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40838&attempt_id=6bd2eaf0-90d4-4c35-87c1-aa25bce62ed9)

Attempted: palemoon

Partial log (click to expand)
```
 3:51.55 /build/palemoon-src/nsprpub/lib/libc/src/plvrsion.c:88:17: warning: variable 'dummy' set but not used [-Wunused-but-set-variable]
 3:51.55      const char *dummy;
 3:51.55                  ^
 4:17.40 make[3]: *** [/build/palemoon-src/config/recurse.mk:37: export] Error 2
 4:17.40 make[2]: *** [/build/palemoon-src/config/rules.mk:541: default] Error 2
 4:17.41 make[1]: *** [/build/palemoon-src/client.mk:399: realbuild] Error 2
 4:17.41 make: *** [client.mk:171: build] Error 2
 4:17.45 38 compiler warnings present.
builder for '/nix/store/lqkkyfgj7irgs1fv65ifm5nb7s53a31f-palemoon-27.9.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/lqkkyfgj7irgs1fv65ifm5nb7s53a31f-palemoon-27.9.2.drv' failed
```
