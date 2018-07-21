From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cozy
Date: Sat, 21 Jul 2018 09:13:41 +0000
Message-ID: <43437.c406782877@nixpkgs.nixlore.dev>
In-Reply-To: <43437@nixpkgs.nixlore.dev>
References: <43437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43437#issuecomment-406782877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43437&attempt_id=5c81fa1b-e46b-4d8d-9500-de747a785300)

Attempted: python.pkgs.dictionaries, python3.pkgs.dictionaries, python.pkgs.python-igraph, python3.pkgs.python-igraph

Partial log (click to expand)
```
OK (skipped=3)
Build type: dynamic extension
Include path: /nix/store/6rplnff2srswj95563hpp4f5ssqbnw7j-igraph/include/igraph
Library path: /nix/store/6rplnff2srswj95563hpp4f5ssqbnw7j-igraph/lib
Runtime library path:
Linked dynamic libraries: igraph
Linked static libraries:
Extra compiler options:
Extra linker options:
error: build of '/nix/store/774q9djcz0xq9dxhcfrwq22g4y8j12m7-python3.6-dictionaries-0.0.1.drv', '/nix/store/hbqy4nqrxqnw8jwm91dh7yjfyki8y9g8-python2.7-dictionaries-0.0.1.drv' failed
```
