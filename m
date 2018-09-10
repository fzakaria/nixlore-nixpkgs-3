From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Mon, 10 Sep 2018 20:29:08 +0000
Message-ID: <46488.c420049605@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420049605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=b96ff3c0-8f99-4570-8c08-67b090a9babd)

Attempted: python27Packages.us, python36Packages.us

Partial log (click to expand)
```
/build/us-1.0.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qv8nx61nrlpg6x1mgl4rfgh4dxbpy7q5-python3.6-us-1.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qv8nx61nrlpg6x1mgl4rfgh4dxbpy7q5-python3.6-us-1.0.0/lib  /nix/store/qv8nx61nrlpg6x1mgl4rfgh4dxbpy7q5-python3.6-us-1.0.0/bin
patching script interpreter paths in /nix/store/qv8nx61nrlpg6x1mgl4rfgh4dxbpy7q5-python3.6-us-1.0.0
checking for references to /build in /nix/store/qv8nx61nrlpg6x1mgl4rfgh4dxbpy7q5-python3.6-us-1.0.0...
wrapping `/nix/store/qv8nx61nrlpg6x1mgl4rfgh4dxbpy7q5-python3.6-us-1.0.0/bin/states'...
/nix/store/hacf2r6d7gn4yh17csf51y6k1dldwra0-python2.7-us-1.0.0
/nix/store/qv8nx61nrlpg6x1mgl4rfgh4dxbpy7q5-python3.6-us-1.0.0
```
