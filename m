From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaarli: 0.9.2 -> 0.9.5
Date: Wed, 28 Feb 2018 04:08:21 +0000
Message-ID: <36018.c369115226@nixpkgs.nixlore.dev>
In-Reply-To: <36018@nixpkgs.nixlore.dev>
References: <36018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36018#issuecomment-369115226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36018&attempt_id=2a06506f-a24b-49f9-857d-f4b06e4ef534)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y80qhglfgb3f2c3zjdn3sz2kqj5v24w8-shaarli-0.9.5
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/y80qhglfgb3f2c3zjdn3sz2kqj5v24w8-shaarli-0.9.5
checking for references to /tmp/nix-build-shaarli-0.9.5.drv-0 in /nix/store/y80qhglfgb3f2c3zjdn3sz2kqj5v24w8-shaarli-0.9.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/8fz53ffasd96rjkqy8i6g5q7xg74cvs7-shaarli-0.9.5-doc
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/8fz53ffasd96rjkqy8i6g5q7xg74cvs7-shaarli-0.9.5-doc
checking for references to /tmp/nix-build-shaarli-0.9.5.drv-0 in /nix/store/8fz53ffasd96rjkqy8i6g5q7xg74cvs7-shaarli-0.9.5-doc...
/nix/store/y80qhglfgb3f2c3zjdn3sz2kqj5v24w8-shaarli-0.9.5
```
