From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Out of memory
Date: Mon, 30 Nov 2015 01:18:42 +0000
Message-ID: <11331.c160492334@nixpkgs.nixlore.dev>
In-Reply-To: <11331@nixpkgs.nixlore.dev>
References: <11331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11331#issuecomment-160492334
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/tmp/nix-build-ghc-7.8.4.drv-0/ghc17738_0/ghc17738_2.split_s: hPutBuf: resource exhausted (No space left on device)
libraries/array/ghc.mk:4: recipe for target 'libraries/array/dist-install/build/Data/Array/Base.p_o' failed
make[1]: *** [libraries/array/dist-install/build/Data/Array/Base.p_o] Error 1
Makefile:71: recipe for target 'all' failed
make: *** [all] Error 2
collect2: error: ld returned 1 exit status
../../gcc-4.9.3/gcc/c/Make-lang.in:71: recipe for target 'cc1' failed
make[3]: *** [cc1] Error 1
rm gcc.pod gfortran.pod
make[3]: Leaving directory '/tmp/nix-build-gfortran-4.9.3.drv-0/build/gcc'
Makefile:4261: recipe for target 'all-stage2-gcc' failed
make[2]: *** [all-stage2-gcc] Error 2
make[2]: Leaving directory '/tmp/nix-build-gfortran-4.9.3.drv-0/build'
Makefile:19333: recipe for target 'stage2-bubble' failed
make[1]: *** [stage2-bubble] Error 2
make[1]: Leaving directory '/tmp/nix-build-gfortran-4.9.3.drv-0/build'
Makefile:19536: recipe for target 'bootstrap' failed
make: *** [bootstrap] Error 2
builder for ‘/nix/store/79wbywpl7qg3fkblv8rxxz50kykvzifi-gfortran-4.9.3.drv’ failed with exit code 2
builder for ‘/nix/store/lj17plw0kwi05vayndxbhhq75ad48np1-ghc-7.8.4.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/f2bqwpqa9yjjmjs11w62x564dpj4rffn-R-3.2.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/gky3ya8sga2mi8rk3sdc49sf5ysn8ppi-gfortran-wrapper-4.9.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/5h1q3pdnh97i1wq5yl5fj0zd6xdngjq7-ghc-7.10.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/8j7vwhszr5qvr9k0krw5bcvyr60bpkh8-ghc-7.10.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/br2fh8k87w9npq493ckai9bk8pr1z113-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ab2x5b8z4b9hz0r1pd2v2gm8il6bfwr2-nixos-system-hackbook-16.03pre71289.7ae05ed.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ab2x5b8z4b9hz0r1pd2v2gm8il6bfwr2-nixos-system-hackbook-16.03pre71289.7ae05ed.drv’ failed
```

**:(**
