From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sun, 27 May 2018 15:48:38 +0000
Message-ID: <41118.c392341520@nixpkgs.nixlore.dev>
In-Reply-To: <41118@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#issuecomment-392341520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41118&attempt_id=cdabed1d-6686-4a66-969c-bfa842f75b62)

Attempted: python3.pkgs.libversion, python2.pkgs.rubymarshal, python3.pkgs.rubymarshal

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.libversion

Partial log (click to expand)
```
while evaluating anonymous function at /home/ofborg/ofborg3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c3/pkgs/development/python-modules/libversion/default.nix:1:1, called from /home/ofborg/ofborg3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c3/lib/customisation.nix:74:12:
while evaluating 'makeOverridablePythonPackage' at /home/ofborg/ofborg3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c3/pkgs/top-level/python-packages.nix:40:37, called from /home/ofborg/ofborg3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c3/pkgs/development/python-modules/libversion/default.nix:3:1:
while evaluating 'makeOverridable' at /home/ofborg/ofborg3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c3/lib/customisation.nix:72:24, called from /home/ofborg/ofborg3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c3/pkgs/top-level/python-packages.nix:42:12:
while evaluating anonymous function at /home/ofborg/ofborg3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c3/pkgs/development/interpreters/python/build-python-package.nix:26:1, called from /home/ofborg/ofborg3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c3/lib/customisation.nix:74:12:
while evaluating anonymous function at /home/ofborg/ofborg3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c3/pkgs/development/interpreters/python/mk-python-derivation.nix:14:1, called from /home/ofborg/ofborg3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c3/pkgs/development/interpreters/python/build-python-package.nix:43:4:
libversion-1.0.0 not supported for interpreter python2.7

/nix/store/swg0796xmgxq8iwvw55ph8m1xjfmpxxw-python3.6-libversion-1.0.0
/nix/store/pgwl2wpa5r287kkc0mdlqc69f2gf9cmd-python2.7-rubymarshal-1.0.3
/nix/store/4ri8aci7r8wpxkqylj36qc0fvl6y4cl0-python3.6-rubymarshal-1.0.3
```
