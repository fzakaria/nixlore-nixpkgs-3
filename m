From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Sun, 11 Nov 2018 03:37:30 +0000
Message-ID: <49676.c437641103@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#issuecomment-437641103
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49676&attempt_id=4fff2b77-01a6-4334-97a6-8ce5c57e9561)

Attempted: pythonPackages.gin-config, python3Packages.gin-config

Partial log (click to expand)
```
Successfully installed gin-config-0.1.1.2
/build/gin-config-0.1.1.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rzwc18kk5fv061ldjlhrfn7mnz8ydpin-python3.6-gin-config-0.1.1.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rzwc18kk5fv061ldjlhrfn7mnz8ydpin-python3.6-gin-config-0.1.1.2/lib
patching script interpreter paths in /nix/store/rzwc18kk5fv061ldjlhrfn7mnz8ydpin-python3.6-gin-config-0.1.1.2
checking for references to /build in /nix/store/rzwc18kk5fv061ldjlhrfn7mnz8ydpin-python3.6-gin-config-0.1.1.2...
/nix/store/37j1b22w440l0bfq45i7j6qsa92890kz-python2.7-gin-config-0.1.1.2
/nix/store/rzwc18kk5fv061ldjlhrfn7mnz8ydpin-python3.6-gin-config-0.1.1.2
```
