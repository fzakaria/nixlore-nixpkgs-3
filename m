From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] meguca: 2018-05-26 -> 2018-06-11
Date: Wed, 27 Jun 2018 14:54:36 +0000
Message-ID: <41823.c400702430@nixpkgs.nixlore.dev>
In-Reply-To: <41823@nixpkgs.nixlore.dev>
References: <41823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41823#issuecomment-400702430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41823&attempt_id=d043767d-96a9-4aeb-ab55-4aa78f06a35a)

Attempted: meguca

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-meguca-unstable-2018-06-23.drv-0/go/src/github.com/bakape/meguca/client_cpp'
make: *** [Makefile:34: wasm] Error 2
error: unable to open output file '/tmp/tmpvwfE_z/cxa_default_handlers.cpp.o': 'No such file or directory'
1 error generated.
ERROR:root:compiler frontend failed to generate LLVM bitcode, halting
error: unable to open output file '/tmp/tmpvwfE_z/cxa_demangle.cpp.o': 'No such file or directory'
1 error generated.
ERROR:root:compiler frontend failed to generate LLVM bitcode, halting
builder for '/nix/store/r25n8ssl1yvdkwlz8cj8gk1i490r9257-meguca-unstable-2018-06-23.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/r25n8ssl1yvdkwlz8cj8gk1i490r9257-meguca-unstable-2018-06-23.drv' failed
```
