From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: 0.10.0 -> 0.11.2
Date: Sun, 22 Jul 2018 00:20:43 +0000
Message-ID: <43938.c406831925@nixpkgs.nixlore.dev>
In-Reply-To: <43938@nixpkgs.nixlore.dev>
References: <43938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43938#issuecomment-406831925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43938&attempt_id=ff128284-f627-4c1e-9fac-7d2b7ee51399)

Attempted: jsonnet

Partial log (click to expand)
```
Exception: Command '/nix/store/rr41xvzb7jsvbzh35waxmzhj2bbipgad-python-2.7.15/bin/python /nix/store/xnaihn68yay36rcrszrlmcvy6mafamci-emscripten-1.37.36/share/emscripten/em++.py /nix/store/xnaihn68yay36rcrszrlmcvy6mafamci-emscripten-1.37.36/share/emscripten/system/lib/libcxxabi/src/cxa_aux_runtime.cpp -o /tmp/tmpxPFMvr/cxa_aux_runtime.cpp.o -std=c++11 -Werror -Oz -I/nix/store/xnaihn68yay36rcrszrlmcvy6mafamci-emscripten-1.37.36/share/emscripten/system/lib/libcxxabi/include' returned non-zero exit status 1
make: *** [Makefile:134: libjsonnet.js] Error 1
error: unable to open output file '/tmp/tmpxPFMvr/cxa_demangle.cpp.o': 'No such file or directory'
1 error generated.
ERROR:root:compiler frontend failed to generate LLVM bitcode, halting
error: unable to open output file '/tmp/tmpxPFMvr/cxa_default_handlers.cpp.o': 'No such file or directory'
1 error generated.
ERROR:root:compiler frontend failed to generate LLVM bitcode, halting
builder for '/nix/store/2wx69jsnc6mnh91g587b4w1b180bci42-jsonnet-0.11.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/2wx69jsnc6mnh91g587b4w1b180bci42-jsonnet-0.11.2.drv' failed
```
