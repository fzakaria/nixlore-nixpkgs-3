From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Tue, 11 Sep 2018 21:07:14 +0000
Message-ID: <44657.c420425824@nixpkgs.nixlore.dev>
In-Reply-To: <44657@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#issuecomment-420425824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44657&attempt_id=12cd3a0d-2b9f-477c-a912-9726a69a5317)

Attempted: python2.pkgs.distributed, python3.pkgs.distributed, python2.pkgs.joblib, python3.pkgs.joblib

Partial log (click to expand)
```
../../nix/store/8j80sfr6rmn7yd161v1f0f1zqm28b1g6-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/tests/test_strings.py . [  4%]
building of '/nix/store/b5j1ydbjjxkn2nvnxsyc4rsllrzlbkm5-python2.7-pandas-0.23.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/ygqffarb34clqzghzfilrzjniv6viw95-python2.7-partd-0.3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6vr0l3c25khg7s4wj5lwpm4n2jan7sxc-python2.7-dask-0.18.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kf7c7bsaxzckjf14m7k57h86vfi0flgl-python2.7-distributed-1.22.1.drv': 2 dependencies couldn't be built
building of '/nix/store/qa3qf1ckgx2aiq3ngqm1ir2dqqf3wzp1-python3.6-pandas-0.23.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qjrb7bqk05ylddl5kz7qzalhl5jmlz3y-python3.6-partd-0.3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/niacdp5h3hpc0zclqcz7mcqj8wlmamls-python3.6-dask-0.18.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9gaq1bb2x16nfrpfc37lc3542zr1kca7-python3.6-distributed-1.22.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/9gaq1bb2x16nfrpfc37lc3542zr1kca7-python3.6-distributed-1.22.1.drv', '/nix/store/9w6xk081d3r5cs8gkchn4gc56f94nfga-python3.6-joblib-0.12.4.drv', '/nix/store/gws5ach6mbyyjkh44pqssssrf8wfwsd4-python2.7-joblib-0.12.4.drv', '/nix/store/kf7c7bsaxzckjf14m7k57h86vfi0flgl-python2.7-distributed-1.22.1.drv' failed
```
