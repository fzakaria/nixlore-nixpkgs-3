From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmic: 2.2.1 -> 2.2.2
Date: Sat, 21 Apr 2018 11:14:27 +0000
Message-ID: <39245.c383285961@nixpkgs.nixlore.dev>
In-Reply-To: <39245@nixpkgs.nixlore.dev>
References: <39245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39245#issuecomment-383285961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39245&attempt_id=acebf036-efcb-4f9d-9c2d-0b784781138f)

Attempted: gimpPlugins.gmic

Partial log (click to expand)
```
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash gimp
cd ../gmic-qt && qmake CONFIG+=release GMIC_PATH=/build/gmic-2.2.2/src PRERELEASE= HOST=gimp gmic_qt.pro && make
/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash: qmake: command not found
make: *** [Makefile:565: gimp_qt] Error 127
builder for '/nix/store/rswfr655fifsrxnd03h0r3172gw74pbf-gmic-2.2.2-gimp-2.8.22-plugin.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/rswfr655fifsrxnd03h0r3172gw74pbf-gmic-2.2.2-gimp-2.8.22-plugin.drv' failed
```
