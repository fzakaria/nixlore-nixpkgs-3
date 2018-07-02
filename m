From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] meguca: 2018-05-26 -> 2018-06-11
Date: Mon, 02 Jul 2018 09:49:42 +0000
Message-ID: <41823.c401740577@nixpkgs.nixlore.dev>
In-Reply-To: <41823@nixpkgs.nixlore.dev>
References: <41823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41823#issuecomment-401740577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41823&attempt_id=a97f5e2a-5828-49fb-8c07-33197b406ea0)

Attempted: meguca

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-meguca-unstable-2018-07-01.drv-0/go/src/github.com/bakape/meguca/client_cpp'
make: *** [Makefile:34: wasm] Error 2
error: unable to open output file '/tmp/tmplC4z4U/cxa_default_handlers.cpp.o': 'No such file or directory'
1 error generated.
ERROR:root:compiler frontend failed to generate LLVM bitcode, halting
error: unable to open output file '/tmp/tmplC4z4U/cxa_demangle.cpp.o': 'No such file or directory'
1 error generated.
ERROR:root:compiler frontend failed to generate LLVM bitcode, halting
builder for '/nix/store/sj8wkpw2kg9w0zhibyfrilcs9192995s-meguca-unstable-2018-07-01.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/sj8wkpw2kg9w0zhibyfrilcs9192995s-meguca-unstable-2018-07-01.drv' failed
```
