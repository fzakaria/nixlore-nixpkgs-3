From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport 18.09: ocamlPackages.cohttp: 1.0.2 -> 1.1.1
Date: Thu, 27 Sep 2018 17:20:47 +0000
Message-ID: <47311.c425173913@nixpkgs.nixlore.dev>
In-Reply-To: <47311@nixpkgs.nixlore.dev>
References: <47311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47311#issuecomment-425173913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47311&attempt_id=44a5f9ec-56bb-4a37-af64-0846664b26c4)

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
builder for '/nix/store/0jzy3la3lk3v4mmljkniw07n5pizsp3x-ocaml4.06.1-cohttp-1.1.1.drv' failed with exit code 1
error: build of '/nix/store/0jzy3la3lk3v4mmljkniw07n5pizsp3x-ocaml4.06.1-cohttp-1.1.1.drv' failed
```
