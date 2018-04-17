From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grass: Compile with libLAS
Date: Tue, 17 Apr 2018 18:49:02 +0000
Message-ID: <39027.c382101430@nixpkgs.nixlore.dev>
In-Reply-To: <39027@nixpkgs.nixlore.dev>
References: <39027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39027#issuecomment-382101430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39027&attempt_id=74842cac-ad38-4d53-9f0c-ff3726b12d4c)

Attempted: grass

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gzzl14pqczimfz67s9zrgcrwv7i8fiwp-grass-7.2.2/lib  /nix/store/gzzl14pqczimfz67s9zrgcrwv7i8fiwp-grass-7.2.2/bin
patching script interpreter paths in /nix/store/gzzl14pqczimfz67s9zrgcrwv7i8fiwp-grass-7.2.2
/nix/store/gzzl14pqczimfz67s9zrgcrwv7i8fiwp-grass-7.2.2/bin/.grass72-wrapped: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/gzzl14pqczimfz67s9zrgcrwv7i8fiwp-grass-7.2.2/grass-7.2.2/gui/scripts/d.wms: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/gzzl14pqczimfz67s9zrgcrwv7i8fiwp-grass-7.2.2/grass-7.2.2/gui/scripts/d.rast3d: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/gzzl14pqczimfz67s9zrgcrwv7i8fiwp-grass-7.2.2/grass-7.2.2/config.status: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/gzzl14pqczimfz67s9zrgcrwv7i8fiwp-grass-7.2.2/grass-7.2.2/tools/mkhtml.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
checking for references to /build in /nix/store/gzzl14pqczimfz67s9zrgcrwv7i8fiwp-grass-7.2.2...
/nix/store/gzzl14pqczimfz67s9zrgcrwv7i8fiwp-grass-7.2.2
```
