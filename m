From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shards: 0.8.0 -> 0.8.1
Date: Sat, 23 Jun 2018 17:50:27 +0000
Message-ID: <42444.c399696735@nixpkgs.nixlore.dev>
In-Reply-To: <42444@nixpkgs.nixlore.dev>
References: <42444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42444#issuecomment-399696735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42444&attempt_id=d635dbb9-79a6-4781-80c2-785ae0360f39)

Attempted: shards

Partial log (click to expand)
```
Crystal::Compiler#codegen<Crystal::Program, Crystal::ASTNode+, Array(Crystal::Compiler::Source), String>:(Tuple(Array(Crystal::Compiler::CompilationUnit), Array(String)) | Nil)
Crystal::Compiler#compile<Array(Crystal::Compiler::Source), String>:Crystal::Compiler::Result
Crystal::Command#run:(Bool | Crystal::Compiler::Result | Nil)
main

[31;1mError: [0m[1myou've found a bug in the Crystal compiler. Please open an issue, including source code that will allow us to reproduce the bug: https://github.com/crystal-lang/crystal/issues[0m
make: *** [Makefile:120: .build/crystal] Error 1
builder for '/nix/store/zl058rv6wiq3vvjzfanb5j3gc49hq1zm-crystal-0.25.0.drv' failed with exit code 2
cannot build derivation '/nix/store/qg0n801gbdvdhy0hsfn3grv45f0vxawb-shards-0.8.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qg0n801gbdvdhy0hsfn3grv45f0vxawb-shards-0.8.1.drv' failed
```
