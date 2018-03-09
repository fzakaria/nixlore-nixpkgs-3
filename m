From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.7.2 -> 27.8.0
Date: Fri, 09 Mar 2018 15:20:05 +0000
Message-ID: <36656.c371842445@nixpkgs.nixlore.dev>
In-Reply-To: <36656@nixpkgs.nixlore.dev>
References: <36656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36656#issuecomment-371842445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36656&attempt_id=73e33510-9a17-4aab-8c5a-12a55c78a2a4)

Partial log (click to expand)
```
 3:50.52 /build/palemoon-src/nsprpub/lib/libc/src/plvrsion.c:88:17: warning: variable 'dummy' set but not used [-Wunused-but-set-variable]
 3:50.52      const char *dummy;
 3:50.52                  ^
 4:16.37 make[3]: *** [/build/palemoon-src/config/recurse.mk:37: export] Error 2
 4:16.38 make[2]: *** [/build/palemoon-src/config/rules.mk:541: default] Error 2
 4:16.38 make[1]: *** [/build/palemoon-src/client.mk:399: realbuild] Error 2
 4:16.38 make: *** [client.mk:171: build] Error 2
 4:16.39 38 compiler warnings present.
builder for '/nix/store/xqc3qaf25a06zg06xrbslgsn0dfk2fsl-palemoon-27.8.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/xqc3qaf25a06zg06xrbslgsn0dfk2fsl-palemoon-27.8.0.drv' failed
```
