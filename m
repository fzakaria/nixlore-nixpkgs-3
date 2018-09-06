From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: cleanup gmpy[2], add phe
Date: Thu, 06 Sep 2018 08:00:15 +0000
Message-ID: <46126.c419002092@nixpkgs.nixlore.dev>
In-Reply-To: <46126@nixpkgs.nixlore.dev>
References: <46126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46126#issuecomment-419002092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46126&attempt_id=e26ca9dd-4342-4b34-bc46-cf7672aef04a)

Attempted: pythonPackages.gmpy, pythonPackages.gmpy2

The following builds were skipped because they don't evaluate on x86_64-darwin: pythonPackages.phe

Partial log (click to expand)
```
                                         ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup build/temp.macosx-10.10-x86_64-2.7/src/gmpy2.o -L/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/lib -lgmp -lmpfr -lmpc -o /private/tmp/nix-build-python2.7-gmpy2-2.0.8.drv-0/gmpy2-2.0.8/gmpy2.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/ws7scskwl981dxdznjzrjsjz5i3n8s4m-python2.7-gmpy-1.17
/nix/store/rwgnwksv2nrhax1lf3yy29pnwp5b09ha-python2.7-gmpy2-2.0.8
```
