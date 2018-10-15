From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ovito: init at 3.0.0
Date: Mon, 15 Oct 2018 19:31:59 +0000
Message-ID: <46846.c429984020@nixpkgs.nixlore.dev>
In-Reply-To: <46846@nixpkgs.nixlore.dev>
References: <46846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46846#issuecomment-429984020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46846&attempt_id=616ba38c-3839-4bf5-98ad-f5d94d88e5ae)

Attempted: python36Packages.ovito

Partial log (click to expand)
```
[ 24%] Built target PyScript_PCH
[ 24%] Built target Gui_PCH
[ 24%] Built target StdObjGui_PCH
[ 24%] Built target StdModGui_PCH
[ 24%] Built target ParticlesGui_PCH
[ 24%] Linking CXX shared library ../../../lib/ovito/libQwt.so
[ 24%] Built target Qwt
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/r89lm06ws66rbfvqcql8n1mnffjip6x1-ovito-3.0.0.drv' failed with exit code 2
error: build of '/nix/store/r89lm06ws66rbfvqcql8n1mnffjip6x1-ovito-3.0.0.drv' failed
```
