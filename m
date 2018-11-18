From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.readme_renderer: 22.0 -> 24.0
Date: Sun, 18 Nov 2018 20:07:57 +0000
Message-ID: <50606.c439721640@nixpkgs.nixlore.dev>
In-Reply-To: <50606@nixpkgs.nixlore.dev>
References: <50606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50606#issuecomment-439721640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50606&attempt_id=2547b7e3-0d18-4431-a66d-e7cf4ad4696a)

Attempted: python2Packages.twine, python3Packages.twine

Partial log (click to expand)
```
/build/twine-1.12.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yvjz4zs7i1gf5siyn3rv305n5k8i82jp-python2.7-twine-1.12.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yvjz4zs7i1gf5siyn3rv305n5k8i82jp-python2.7-twine-1.12.1/lib  /nix/store/yvjz4zs7i1gf5siyn3rv305n5k8i82jp-python2.7-twine-1.12.1/bin
patching script interpreter paths in /nix/store/yvjz4zs7i1gf5siyn3rv305n5k8i82jp-python2.7-twine-1.12.1
checking for references to /build in /nix/store/yvjz4zs7i1gf5siyn3rv305n5k8i82jp-python2.7-twine-1.12.1...
wrapping `/nix/store/yvjz4zs7i1gf5siyn3rv305n5k8i82jp-python2.7-twine-1.12.1/bin/twine'...
/nix/store/yvjz4zs7i1gf5siyn3rv305n5k8i82jp-python2.7-twine-1.12.1
/nix/store/vz67q6aaib43kj6dpnk2qsf5s4qw4ip0-python3.6-twine-1.12.1
```
