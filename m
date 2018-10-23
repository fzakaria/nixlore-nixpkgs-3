From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinx: 1.7.9 -> 1.8.2
Date: Tue, 23 Oct 2018 17:57:10 +0000
Message-ID: <48841.c432353460@nixpkgs.nixlore.dev>
In-Reply-To: <48841@nixpkgs.nixlore.dev>
References: <48841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48841#issuecomment-432353460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48841&attempt_id=de65149a-4920-4ed9-a1d5-3fb377d03601)

Attempted: python27Packages.sphinx, python36Packages.sphinx

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7h92ldvpi371rmhis3c47gp3n0d1ggfa-python2.7-Sphinx-1.8.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7h92ldvpi371rmhis3c47gp3n0d1ggfa-python2.7-Sphinx-1.8.1/lib  /nix/store/7h92ldvpi371rmhis3c47gp3n0d1ggfa-python2.7-Sphinx-1.8.1/bin
patching script interpreter paths in /nix/store/7h92ldvpi371rmhis3c47gp3n0d1ggfa-python2.7-Sphinx-1.8.1
checking for references to /build in /nix/store/7h92ldvpi371rmhis3c47gp3n0d1ggfa-python2.7-Sphinx-1.8.1...
wrapping `/nix/store/7h92ldvpi371rmhis3c47gp3n0d1ggfa-python2.7-Sphinx-1.8.1/bin/sphinx-autogen'...
wrapping `/nix/store/7h92ldvpi371rmhis3c47gp3n0d1ggfa-python2.7-Sphinx-1.8.1/bin/sphinx-quickstart'...
wrapping `/nix/store/7h92ldvpi371rmhis3c47gp3n0d1ggfa-python2.7-Sphinx-1.8.1/bin/sphinx-build'...
wrapping `/nix/store/7h92ldvpi371rmhis3c47gp3n0d1ggfa-python2.7-Sphinx-1.8.1/bin/sphinx-apidoc'...
error: build of '/nix/store/02mlqg9553bj8byhwnjsc1j83chddr8z-python3.6-Sphinx-1.8.1.drv' failed
```
