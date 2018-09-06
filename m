From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: cleanup gmpy[2], add phe
Date: Thu, 06 Sep 2018 08:00:09 +0000
Message-ID: <46126.c419002056@nixpkgs.nixlore.dev>
In-Reply-To: <46126@nixpkgs.nixlore.dev>
References: <46126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46126#issuecomment-419002056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46126&attempt_id=53489995-ada5-4cf5-8801-290a33375a22)

Attempted: pythonPackages.gmpy, pythonPackages.gmpy2

The following builds were skipped because they don't evaluate on x86_64-linux: pythonPackages.phe

Partial log (click to expand)
```
 __MPFR_DECLSPEC int mpfr_root (mpfr_ptr, mpfr_srcptr, unsigned long,
                     ^~~~~~~~~
gcc -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/src/gmpy2.o -L/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/lib -lgmp -lmpfr -lmpc -lpython2.7 -o /build/gmpy2-2.0.8/gmpy2.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/ji6avg64m8q289ixix9zwx5xr7r60yrx-python2.7-gmpy-1.17
/nix/store/7b120xr2fid9hir980i4n2v8agd6rdmq-python2.7-gmpy2-2.0.8
```
