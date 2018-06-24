From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.1070 -> 0.8.1138
Date: Sun, 24 Jun 2018 05:53:25 +0000
Message-ID: <42492.c399731602@nixpkgs.nixlore.dev>
In-Reply-To: <42492@nixpkgs.nixlore.dev>
References: <42492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42492#issuecomment-399731602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42492&attempt_id=ccdddf5d-9338-4c65-ae67-7b454e83737a)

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
builder for '/nix/store/cvwaf7pv02nhxjg5gihvnsyxqclxjw3b-mono-5.0.1.1.drv' failed with exit code 2
cannot build derivation '/nix/store/m0idx4glhzg42n1blv7302h3j8k3yw5s-jackett-0.8.1138.drv': 1 dependencies couldn't be built
error: build of '/nix/store/m0idx4glhzg42n1blv7302h3j8k3yw5s-jackett-0.8.1138.drv' failed
```
