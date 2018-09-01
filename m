From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findlib: make scripts using `#use "topfind"` work
Date: Sat, 01 Sep 2018 16:41:12 +0000
Message-ID: <45799.c417871591@nixpkgs.nixlore.dev>
In-Reply-To: <45799@nixpkgs.nixlore.dev>
References: <45799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45799#issuecomment-417871591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45799&attempt_id=02badf3b-d18d-4051-83b0-15389a6747a0)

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
builder for '/nix/store/9jlrvqjg1052mk4alb44xa9rxfzh8rmp-ocaml4.06.1-decompress-0.6.drv' failed with exit code 2
error: build of '/nix/store/9jlrvqjg1052mk4alb44xa9rxfzh8rmp-ocaml4.06.1-decompress-0.6.drv' failed
```
