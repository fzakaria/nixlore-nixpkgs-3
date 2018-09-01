From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findlib: make scripts using `#use "topfind"` work
Date: Sat, 01 Sep 2018 16:39:17 +0000
Message-ID: <45799.c417871478@nixpkgs.nixlore.dev>
In-Reply-To: <45799@nixpkgs.nixlore.dev>
References: <45799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45799#issuecomment-417871478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45799&attempt_id=616a0327-847a-4b2a-9c6b-801b9c6421a4)

Attempted: ocamlPackages.decompress

Partial log (click to expand)
```
unpacking source archive /nix/store/lrdsqf4imhdzm99x0j28azzfiwr65m2k-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
Cannot find file topfind.
Unknown directive `require'.
builder for '/nix/store/r88r3z2g1qi2152bmwyv5qg4crmj6j92-ocaml4.06.1-decompress-0.6.drv' failed with exit code 2
error: build of '/nix/store/r88r3z2g1qi2152bmwyv5qg4crmj6j92-ocaml4.06.1-decompress-0.6.drv' failed
```
