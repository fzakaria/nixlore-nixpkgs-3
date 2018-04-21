From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmic: 2.2.1 -> 2.2.2
Date: Sat, 21 Apr 2018 12:07:44 +0000
Message-ID: <39245.c383290086@nixpkgs.nixlore.dev>
In-Reply-To: <39245@nixpkgs.nixlore.dev>
References: <39245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39245#issuecomment-383290086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39245&attempt_id=64cb8d1c-2e74-407b-8603-9586ed093e15)

Attempted: gimpPlugins.gmic

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash gimp
cd ../gmic-qt && qmake CONFIG+=release GMIC_PATH=/build/gmic-2.2.2/src PRERELEASE= HOST=gimp gmic_qt.pro && make
/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash: qmake: command not found
make: *** [Makefile:565: gimp_qt] Error 127
builder for '/nix/store/ywkp8h6sy94iscb7i5hklik635x5xvla-gmic-2.2.2-gimp-2.8.22-plugin.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/ywkp8h6sy94iscb7i5hklik635x5xvla-gmic-2.2.2-gimp-2.8.22-plugin.drv' failed
```
