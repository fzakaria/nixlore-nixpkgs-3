From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cozy
Date: Sat, 21 Jul 2018 09:23:40 +0000
Message-ID: <43437.c406783354@nixpkgs.nixlore.dev>
In-Reply-To: <43437@nixpkgs.nixlore.dev>
References: <43437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43437#issuecomment-406783354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43437&attempt_id=acad41ff-1419-4e38-bec8-71267a289b1f)

Attempted: python.pkgs.dictionaries, python3.pkgs.dictionaries, python.pkgs.python-igraph, python3.pkgs.python-igraph

Partial log (click to expand)
```
OK (skipped=3)
Build type: dynamic extension
Include path: /nix/store/f4vz2rkknkq9bjs8dkxp7di1qxqhsp5y-igraph/include/igraph
Library path: /nix/store/f4vz2rkknkq9bjs8dkxp7di1qxqhsp5y-igraph/lib
Runtime library path:
Linked dynamic libraries: igraph
Linked static libraries:
Extra compiler options:
Extra linker options:
error: build of '/nix/store/nn38yzsax0adigx7wbqb188dv09z1wx4-python2.7-dictionaries-0.0.1.drv', '/nix/store/vxnfqc15113m2f8yygfh08pmrbwzfijg-python3.6-dictionaries-0.0.1.drv' failed
```
