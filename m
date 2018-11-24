From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Sage refactor
Date: Sat, 24 Nov 2018 23:14:02 +0000
Message-ID: <50998.c441402816@nixpkgs.nixlore.dev>
In-Reply-To: <50998@nixpkgs.nixlore.dev>
References: <50998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50998#issuecomment-441402816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50998&attempt_id=6e5b85fc-d7de-4d28-bf0c-2e5e72e71767)

Attempted: sage

Partial log (click to expand)
```
 static void mpz_to_ZZ(struct ZZ* output, mpz_srcptr x)
             ^~~~~~~~~
g++ -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/build/cythonized/sage/libs/ntl/ntl_lzz_pContext.o -L/build/sage-src-8.4/lib -L/nix/store/irrwwhym6v41phf2707jb8nccf6jzai3-python-2.7.15/lib -lntl -lgmp -lm -lstdc++ -lpython2.7 -o build/lib.linux-x86_64-2.7/sage/libs/ntl/ntl_lzz_pContext.so -lpari
building of '/nix/store/ji4jkikwdl2723aisakbwijhkkx7av49-python2.7-sagelib-8.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/66hhhzs4xhs6n80l0m3avn4ifijpcspb-python-2.7.15-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iwnyn2iyxqk6b3wm80w3r080cviwmim9-sage-env.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xldrgsf9cnvyrwkrnbyhncxyh0dwn6zf-sage-with-env-8.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ab3pzhz8n3c0l63g4yznhiihw7an3053-sage-tests-8.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bxj63ipkgbqz834izspnhiy3d09ngpa1-sage-8.4.drv': 2 dependencies couldn't be built
error: build of '/nix/store/bxj63ipkgbqz834izspnhiy3d09ngpa1-sage-8.4.drv' failed
```
