From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass-keeagent: 0.8.1 -> 0.10.1
Date: Fri, 10 Aug 2018 13:23:19 +0000
Message-ID: <44855.c412080751@nixpkgs.nixlore.dev>
In-Reply-To: <44855@nixpkgs.nixlore.dev>
References: <44855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44855#issuecomment-412080751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44855&attempt_id=da23c8ea-a6fe-4b16-ad85-77ae89bbf76e)

Attempted: keepass-keeagent

Partial log (click to expand)
```
make[4]: *** [Makefile:53: profile-do--basic--all] Error 2
make[3]: *** [Makefile:49: profiles-do--all] Error 2
make[2]: *** [Makefile:636: all-local] Error 2
make[2]: Leaving directory '/build/mono-5.8.0.108/runtime'
make[1]: *** [Makefile:549: all-recursive] Error 1
make[1]: Leaving directory '/build/mono-5.8.0.108'
make: *** [Makefile:479: all] Error 2
builder for '/nix/store/wi9nhzwds2aifh7nwvpmfw5skak7i967-mono-5.8.0.108.drv' failed with exit code 2
cannot build derivation '/nix/store/l14c8f1rrga4x16hhwa08fr8pzlcfls6-keeagent-0.10.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/l14c8f1rrga4x16hhwa08fr8pzlcfls6-keeagent-0.10.1.drv' failed
```
