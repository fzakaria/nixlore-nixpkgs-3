From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.9.4 -> 1.10.1
Date: Fri, 28 Sep 2018 18:30:18 +0000
Message-ID: <47405.c425526621@nixpkgs.nixlore.dev>
In-Reply-To: <47405@nixpkgs.nixlore.dev>
References: <47405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47405#issuecomment-425526621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47405&attempt_id=6c5350e6-0bf0-401e-ace9-f04ccf8f517f)

Attempted: yarn2nix

Partial log (click to expand)
```
Processing  yarn2nix
Linked yarn2nix
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1x7nwmbx72qkmzvmh3ar5p13kx3n4q6d-yarn2nix-1.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1x7nwmbx72qkmzvmh3ar5p13kx3n4q6d-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/1x7nwmbx72qkmzvmh3ar5p13kx3n4q6d-yarn2nix-1.0.0
/nix/store/1x7nwmbx72qkmzvmh3ar5p13kx3n4q6d-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/1q63wrdf11d7jl2pbgwpdxs69a17il6g-nodejs-8.11.4/bin/node"
checking for references to /build in /nix/store/1x7nwmbx72qkmzvmh3ar5p13kx3n4q6d-yarn2nix-1.0.0...
/nix/store/1x7nwmbx72qkmzvmh3ar5p13kx3n4q6d-yarn2nix-1.0.0
```
