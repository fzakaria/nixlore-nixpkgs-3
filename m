From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findlib: make scripts using `#use "topfind"` work
Date: Sat, 01 Sep 2018 16:40:28 +0000
Message-ID: <45799.c417871557@nixpkgs.nixlore.dev>
In-Reply-To: <45799@nixpkgs.nixlore.dev>
References: <45799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45799#issuecomment-417871557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45799&attempt_id=8febba78-317e-470b-a7d2-d372749b6fab)

Attempted: ocamlPackages.decompress

Partial log (click to expand)
```
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
Cannot find file topfind.
Unknown directive `require'.
builder for '/nix/store/k2wx9wamx947ryq5sy2d680w1ly4rxmc-ocaml4.06.1-decompress-0.6.drv' failed with exit code 2
error: build of '/nix/store/k2wx9wamx947ryq5sy2d680w1ly4rxmc-ocaml4.06.1-decompress-0.6.drv' failed
```
