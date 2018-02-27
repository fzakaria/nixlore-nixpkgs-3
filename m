From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib: 1.2.15.3 -> 3.1
Date: Tue, 27 Feb 2018 12:44:42 +0000
Message-ID: <35697.c368861661@nixpkgs.nixlore.dev>
In-Reply-To: <35697@nixpkgs.nixlore.dev>
References: <35697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35697#issuecomment-368861661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35697&attempt_id=25b46e34-131b-46b5-82e2-f8737192306a)

Partial log (click to expand)
```
Riglist.hsc:272:5: note: in expansion of macro ‘hsc_num’
Riglist.hsc:273:14: error: ‘RIG_MODEL_RPC’ undeclared (first use in this function); did you mean ‘RIG_MODEL_K3’?
/nix/store/1ys43yxkcx64r7n62jp81xnk355wcr7q-bindings-DSL-1.0.24/lib/ghc-8.2.2/bindings-DSL-1.0.24/include/bindings.dsl.h:80:27: note: in definition of macro ‘bc_decimal’
 #define bc_decimal(name) (name) > 0 \
                           ^~~~
Riglist.hsc:273:5: note: in expansion of macro ‘hsc_num’
compiling dist/build/Bindings/Hamlib/Riglist_hsc_make.c failed (exit code 1)
command was: /nix/store/gqg2vrcq7krqi9rrl6pphvsg81sb8pjw-gcc-wrapper-7.3.0/bin/gcc -c dist/build/Bindings/Hamlib/Riglist_hsc_make.c -o dist/build/Bindings/Hamlib/Riglist_hsc_make.o -fno-stack-protector -fno-stack-protector -D__GLASGOW_HASKELL__=802 -Dlinux_BUILD_OS=1 -Dx86_64_BUILD_ARCH=1 -Dlinux_HOST_OS=1 -Dx86_64_HOST_ARCH=1 -Iinclude -I/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/include -fPIC -Idist/build/autogen -Idist/build/global-autogen -include dist/build/autogen/cabal_macros.h -I/nix/store/1ys43yxkcx64r7n62jp81xnk355wcr7q-bindings-DSL-1.0.24/lib/ghc-8.2.2/bindings-DSL-1.0.24/include -I/nix/store/70bs1dmdv2m2vxbd38hd5d50lf6d4apm-ghc-8.2.2/lib/ghc-8.2.2/base-4.10.1.0/include -I/nix/store/y3i33b153qrk9d9ln1yn60rihwb4dv5n-gmp-6.1.2-dev/include -I/nix/store/70bs1dmdv2m2vxbd38hd5d50lf6d4apm-ghc-8.2.2/lib/ghc-8.2.2/integer-gmp-1.0.1.0/include -I/nix/store/70bs1dmdv2m2vxbd38hd5d50lf6d4apm-ghc-8.2.2/lib/ghc-8.2.2/include -I/nix/store/70bs1dmdv2m2vxbd38hd5d50lf6d4apm-ghc-8.2.2/lib/ghc-8.2.2/include/
builder for ‘/nix/store/5zyw4k13y3l06p4rsvywm333v43kkn5a-bindings-hamlib-0.1.0.0.drv’ failed with exit code 1
error: build of ‘/nix/store/5zyw4k13y3l06p4rsvywm333v43kkn5a-bindings-hamlib-0.1.0.0.drv’ failed
```
