From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.151 -> 0.8.716
Date: Fri, 09 Mar 2018 05:06:52 +0000
Message-ID: <36601.c371714713@nixpkgs.nixlore.dev>
In-Reply-To: <36601@nixpkgs.nixlore.dev>
References: <36601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36601#issuecomment-371714713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36601&attempt_id=3f0260a4-731c-4ba4-9c2b-c6de588a77db)

Partial log (click to expand)
```
make[4]: *** [Makefile:51: profile-do--basic--all] Error 2
make[3]: *** [Makefile:47: profiles-do--all] Error 2
make[2]: *** [Makefile:583: all-local] Error 2
make[2]: Leaving directory '/build/mono-5.0.1.1/runtime'
make[1]: *** [Makefile:532: all-recursive] Error 1
make[1]: Leaving directory '/build/mono-5.0.1.1'
make: *** [Makefile:462: all] Error 2
builder for '/nix/store/khgh6sx3b6701q2l47322j4gv54fc0w3-mono-5.0.1.1.drv' failed with exit code 2
cannot build derivation '/nix/store/yk1w4yvm47nrv26c5ljgixcivg8bp4an-jackett-0.8.716.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/yk1w4yvm47nrv26c5ljgixcivg8bp4an-jackett-0.8.716.drv' failed
```
