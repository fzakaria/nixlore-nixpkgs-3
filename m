From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: cleanup gmpy[2], add phe
Date: Thu, 06 Sep 2018 08:01:22 +0000
Message-ID: <46126.c419002413@nixpkgs.nixlore.dev>
In-Reply-To: <46126@nixpkgs.nixlore.dev>
References: <46126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46126#issuecomment-419002413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46126&attempt_id=f371a789-497c-42b1-91d7-47ca1e22a140)

Attempted: pythonPackages.gmpy, pythonPackages.gmpy2

The following builds were skipped because they don't evaluate on aarch64-linux: pythonPackages.phe

Partial log (click to expand)
```
 __MPFR_DECLSPEC int mpfr_root (mpfr_ptr, mpfr_srcptr, unsigned long,
                     ^~~~~~~~~
gcc -pthread -shared -lgcc_s build/temp.linux-aarch64-2.7/src/gmpy2.o -L/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/lib -lgmp -lmpfr -lmpc -lpython2.7 -o /build/gmpy2-2.0.8/gmpy2.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/x53vvlf21yziy6slp4y29hqfabk6mx50-python2.7-gmpy-1.17
/nix/store/v8063g1p8fag87pldcb2xmfg89sb89xl-python2.7-gmpy2-2.0.8
```
