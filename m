From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.checkseum: init at 0.0.3
Date: Wed, 14 Nov 2018 06:51:57 +0000
Message-ID: <49733.c438557304@nixpkgs.nixlore.dev>
In-Reply-To: <49733@nixpkgs.nixlore.dev>
References: <49733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49733#issuecomment-438557304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49733&attempt_id=41ddbaf8-bf2b-4624-b369-81d1667060c9)

Attempted: ocamlPackages.checkseum

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/0qai8z8rq0h9s60l8177wp9wprw9zfgc-ocaml4.06.1-alcotest-0.8.2/lib
patching script interpreter paths in /nix/store/0qai8z8rq0h9s60l8177wp9wprw9zfgc-ocaml4.06.1-alcotest-0.8.2
checking for references to /build in /nix/store/0qai8z8rq0h9s60l8177wp9wprw9zfgc-ocaml4.06.1-alcotest-0.8.2...
building '/nix/store/jksfsd7bwdipsp84jq6kcns8piq93ci5-ocaml4.06.1-checkseum-0.0.3.drv'...
unpacking sources
unpacking source archive /nix/store/ll7wggm6bk1gf0r80hp8bh1r77ydh505-checkseum-v0.0.3.tbz
source root is checkseum-v0.0.3
rm: cannot remove 'src-c': No such file or directory
builder for '/nix/store/jksfsd7bwdipsp84jq6kcns8piq93ci5-ocaml4.06.1-checkseum-0.0.3.drv' failed with exit code 1
error: build of '/nix/store/jksfsd7bwdipsp84jq6kcns8piq93ci5-ocaml4.06.1-checkseum-0.0.3.drv' failed
```
