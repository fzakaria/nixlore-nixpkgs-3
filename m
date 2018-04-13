From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.0.1 -> 7.0.2
Date: Fri, 13 Apr 2018 15:15:42 +0000
Message-ID: <38906.c381168145@nixpkgs.nixlore.dev>
In-Reply-To: <38906@nixpkgs.nixlore.dev>
References: <38906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38906#issuecomment-381168145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38906&attempt_id=4bed78dd-9985-4f2b-8a98-f0f7c9ebd2ca)

Attempted: tribler

Partial log (click to expand)
```
cannot build derivation '/nix/store/7f38vlgd3ngxqg2gqgvq45wjxwyrhd0b-python2.7-cheroot-6.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/03h9w7b930nbzc4c9j1czaly944396x7-python2.7-CherryPy-14.0.1.drv': 3 dependencies couldn't be built
preallocating file of 2869648 bytes: No space left on device
  7  135M    7 10.7M    0     0   874k      0  0:02:38  0:00:12  0:02:26 1067k
curl: (23) Failed writing body (2490 != 16347)
error: cannot download Tribler-v7.0.2.tar.xz from any mirror
builder for '/nix/store/2n19a0cqv4sw5p6y2zmpdp58mqzcyg4m-Tribler-v7.0.2.tar.xz.drv' failed with exit code 1
note: build failure may have been caused by lack of free disk space
cannot build derivation '/nix/store/8xfih56yhiwq8ds2sdd1ifnnz43cimac-tribler-7.0.2.drv': 4 dependencies couldn't be built
error: build of '/nix/store/8xfih56yhiwq8ds2sdd1ifnnz43cimac-tribler-7.0.2.drv' failed
```
