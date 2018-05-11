From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.929 -> 0.8.953
Date: Fri, 11 May 2018 14:30:43 +0000
Message-ID: <40349.c388380965@nixpkgs.nixlore.dev>
In-Reply-To: <40349@nixpkgs.nixlore.dev>
References: <40349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40349#issuecomment-388380965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40349&attempt_id=39ab685d-6bc3-4bb0-8d0a-0f12b1f96503)

Attempted: jackett

Partial log (click to expand)
```
make[4]: *** [Makefile:51: profile-do--basic--all] Error 2
make[3]: *** [Makefile:47: profiles-do--all] Error 2
make[2]: *** [Makefile:614: all-local] Error 2
make[2]: Leaving directory '/build/mono-5.0.1.1/runtime'
make[1]: *** [Makefile:532: all-recursive] Error 1
make[1]: Leaving directory '/build/mono-5.0.1.1'
make: *** [Makefile:462: all] Error 2
builder for '/nix/store/scjj8j0vlwgiqcwwiv7h7x8i17av96xy-mono-5.0.1.1.drv' failed with exit code 2
cannot build derivation '/nix/store/ipw3xx3gpy5rha8a0665a8bx685fi9w6-jackett-0.8.953.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ipw3xx3gpy5rha8a0665a8bx685fi9w6-jackett-0.8.953.drv' failed
```
