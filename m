From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Wed, 08 Aug 2018 20:32:02 +0000
Message-ID: <44657.c411542396@nixpkgs.nixlore.dev>
In-Reply-To: <44657@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#issuecomment-411542396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44657&attempt_id=70d9ba0e-023a-4fc2-ad9b-48f137e8f30f)

Attempted: python2.pkgs.distributed, python3.pkgs.distributed

Partial log (click to expand)
```
cannot build derivation '/nix/store/clzis8sxxbjxrgcpzj59jd1zpqpwdmjs-python3.6-joblib-0.12.2.drv': 1 dependencies couldn't be built
test_pytest_timeout.py ...................................               [100%]

========================== 35 passed in 94.51 seconds ==========================
cannot build derivation '/nix/store/ixjalzamq475gcf8nkm6lqwymaijfdb0-python2.7-distributed-1.22.1.drv': 3 dependencies couldn't be built
test_pytest_timeout.py ...................................               [100%]

========================= 35 passed in 121.42 seconds ==========================
cannot build derivation '/nix/store/6vbqnpivvxj2vjx2ylq633i6lkpb79hn-python3.6-distributed-1.22.1.drv': 3 dependencies couldn't be built
error: build of '/nix/store/6vbqnpivvxj2vjx2ylq633i6lkpb79hn-python3.6-distributed-1.22.1.drv', '/nix/store/ixjalzamq475gcf8nkm6lqwymaijfdb0-python2.7-distributed-1.22.1.drv' failed
```
