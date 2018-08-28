From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obliv-c: 0.0pre20170827 -> 0.0pre20180624
Date: Tue, 28 Aug 2018 05:00:20 +0000
Message-ID: <45691.c416451760@nixpkgs.nixlore.dev>
In-Reply-To: <45691@nixpkgs.nixlore.dev>
References: <45691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45691#issuecomment-416451760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45691&attempt_id=598a576c-12b6-4449-b8d8-506820fb5fc3)

Attempted: obliv-c

Partial log (click to expand)
```
ocamlfind ocamlc -c -I src -I src/ext -I src/frontc -I src/ocamlutil -I src/ext/blockinggraph -I src/ext/callgraph -I src/ext/canonicalize -I src/ext/ccl -I src/ext/cqualann -I src/ext/dataslicing -I src/ext/epicenter -I src/ext/heapify -I src/ext/inliner -I src/ext/liveness -I src/ext/llvm -I src/ext/logcalls -I src/ext/logwrites -I src/ext/oblivc -I src/ext/oneret -I src/ext/partial -I src/ext/processObliv -I src/ext/pta -I src/ext/sfi -I src/ext/simplemem -I src/ext/simplify -I src/ext/zrapp -o src/cilint.cmi src/cilint.mli
+ ocamlfind ocamlc -c -I src -I src/ext -I src/frontc -I src/ocamlutil -I src/ext/blockinggraph -I src/ext/callgraph -I src/ext/canonicalize -I src/ext/ccl -I src/ext/cqualann -I src/ext/dataslicing -I src/ext/epicenter -I src/ext/heapify -I src/ext/inliner -I src/ext/liveness -I src/ext/llvm -I src/ext/logcalls -I src/ext/logwrites -I src/ext/oblivc -I src/ext/oneret -I src/ext/partial -I src/ext/processObliv -I src/ext/pta -I src/ext/sfi -I src/ext/simplemem -I src/ext/simplify -I src/ext/zrapp -o src/cilint.cmi src/cilint.mli
File "src/cilint.mli", line 6, characters 36-51:
Error: Unbound module Big_int
Command exited with code 2.
make[1]: *** [Makefile:144: ocamlbuild] Error 10
make[1]: Leaving directory '/build/source'
make: *** [Makefile:412: install-local] Error 2
builder for '/nix/store/ddv1rn5akkdcnbkvakadw31zgsv1i3rd-obliv-c-0.0pre20180624.drv' failed with exit code 2
error: build of '/nix/store/ddv1rn5akkdcnbkvakadw31zgsv1i3rd-obliv-c-0.0pre20180624.drv' failed
```
