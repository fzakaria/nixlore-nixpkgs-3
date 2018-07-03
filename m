From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: 2.0.0.5163 -> 2.0.0.5228
Date: Tue, 03 Jul 2018 23:28:14 +0000
Message-ID: <42953.c402319818@nixpkgs.nixlore.dev>
In-Reply-To: <42953@nixpkgs.nixlore.dev>
References: <42953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42953#issuecomment-402319818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42953&attempt_id=c2a3a994-c2fb-49f0-a64f-a72320d10f50)

Attempted: sonarr

Partial log (click to expand)
```
make[4]: *** [Makefile:53: profile-do--basic--all] Error 2
make[3]: *** [Makefile:49: profiles-do--all] Error 2
make[2]: *** [Makefile:636: all-local] Error 2
make[2]: Leaving directory '/build/mono-5.8.0.108/runtime'
make[1]: *** [Makefile:549: all-recursive] Error 1
make[1]: Leaving directory '/build/mono-5.8.0.108'
make: *** [Makefile:479: all] Error 2
builder for '/nix/store/r2vcq1mkka4rhiwkkixhm3rz2g1dvb2q-mono-5.8.0.108.drv' failed with exit code 2
cannot build derivation '/nix/store/xr9w14wi5i7d6rim1pyw0rd68mcrvqrg-sonarr-2.0.0.5228.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xr9w14wi5i7d6rim1pyw0rd68mcrvqrg-sonarr-2.0.0.5228.drv' failed
```
