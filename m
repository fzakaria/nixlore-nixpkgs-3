From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport 18.09: ocamlPackages.cohttp: 1.0.2 -> 1.1.1
Date: Thu, 27 Sep 2018 17:21:09 +0000
Message-ID: <47311.c425174061@nixpkgs.nixlore.dev>
In-Reply-To: <47311@nixpkgs.nixlore.dev>
References: <47311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47311#issuecomment-425174061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47311&attempt_id=07449ab3-6588-4be5-9cdb-46417b5133a4)

Attempted: ocamlPackages.cohttp

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
File "dune-project", line 1, characters 11-14:
Error: Version 1.1 of dune is not supported.
Supported versions:
- 0.0
- 1.0
builder for '/nix/store/k3rz17k4v0xf4d5chi0qnqxqb40zlcjq-ocaml4.06.1-cohttp-1.1.1.drv' failed with exit code 1
error: build of '/nix/store/k3rz17k4v0xf4d5chi0qnqxqb40zlcjq-ocaml4.06.1-cohttp-1.1.1.drv' failed
```
