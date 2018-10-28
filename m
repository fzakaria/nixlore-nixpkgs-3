From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.networkx: 2.1 -> 2.2
Date: Sun, 28 Oct 2018 14:38:17 +0000
Message-ID: <49280.c433711305@nixpkgs.nixlore.dev>
In-Reply-To: <49280@nixpkgs.nixlore.dev>
References: <49280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49280#issuecomment-433711305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49280&attempt_id=3a228eac-f2cd-45e9-af35-3ed6f29bdd43)

Attempted: sage

Partial log (click to expand)
```
build/cythonized/sage/libs/ntl/ntlwrap_impl.h:41:13: warning: 'void mpz_to_ZZ(NTL::ZZ*, mpz_srcptr)' defined but not used [-Wunused-function]
 static void mpz_to_ZZ(struct ZZ* output, mpz_srcptr x)
             ^~~~~~~~~
building of '/nix/store/s70di4v1zsis8dkc8akbcjc1bzgvq6s8-python2.7-sagelib-8.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/vjqgzbgxdi4ck97k4rm66vyr8r6jwf83-python-2.7.15-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fl9byib0ffmlxgqmmfw0zs69lmbx5l3s-sage-env.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1ql5m11s4q7ak5kh0aj3rj6dlhk3f1nh-sage-with-env-8.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k37zwr5bkqv791xiran0raic7k8ja0hq-sage-tests-8.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/myy36fm99wlj5zpaxgbcfn934g0xjb9v-sage-8.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/myy36fm99wlj5zpaxgbcfn934g0xjb9v-sage-8.4.drv' failed
```
