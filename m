From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmic: 2.2.1 -> 2.2.2
Date: Sat, 21 Apr 2018 11:14:44 +0000
Message-ID: <39245.c383285973@nixpkgs.nixlore.dev>
In-Reply-To: <39245@nixpkgs.nixlore.dev>
References: <39245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39245#issuecomment-383285973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39245&attempt_id=b6c4c13e-c381-4216-9556-77a85f75e6ee)

Attempted: gimpPlugins.gmic

Partial log (click to expand)
```
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash gimp
cd ../gmic-qt && qmake CONFIG+=release GMIC_PATH=/private/tmp/nix-build-gmic-2.2.2-gimp-2.8.22-plugin.drv-0/gmic-2.2.2/src PRERELEASE= HOST=gimp gmic_qt.pro && make
/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash: qmake: command not found
make: *** [Makefile:565: gimp_qt] Error 127
builder for '/nix/store/gka0gz4ab7p2djzdnfgi892m0qihjpwb-gmic-2.2.2-gimp-2.8.22-plugin.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/gka0gz4ab7p2djzdnfgi892m0qihjpwb-gmic-2.2.2-gimp-2.8.22-plugin.drv' failed
```
