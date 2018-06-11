From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.GitPython: set path to git executable
Date: Mon, 11 Jun 2018 16:38:55 +0000
Message-ID: <41844.c396306694@nixpkgs.nixlore.dev>
In-Reply-To: <41844@nixpkgs.nixlore.dev>
References: <41844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41844#issuecomment-396306694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41844&attempt_id=b8f860ba-249a-4e36-b45b-f573afc3f5fb)

Attempted: pythonPackages.GitPython, python3Packages.GitPython

Partial log (click to expand)
```
Successfully installed GitPython-2.1.9
/build/GitPython-2.1.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5f00nvjrw88ryphpl5ivki0v5zipdrck-python3.6-GitPython-2.1.9
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5f00nvjrw88ryphpl5ivki0v5zipdrck-python3.6-GitPython-2.1.9/lib
patching script interpreter paths in /nix/store/5f00nvjrw88ryphpl5ivki0v5zipdrck-python3.6-GitPython-2.1.9
checking for references to /build in /nix/store/5f00nvjrw88ryphpl5ivki0v5zipdrck-python3.6-GitPython-2.1.9...
/nix/store/vrynn3ws0309xyl43gr0ppq8qk9vg89s-python2.7-GitPython-2.1.9
/nix/store/5f00nvjrw88ryphpl5ivki0v5zipdrck-python3.6-GitPython-2.1.9
```
