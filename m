From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix clblas and libgpuarray on darwin
Date: Sun, 15 Apr 2018 20:29:51 +0000
Message-ID: <38971.c381435562@nixpkgs.nixlore.dev>
In-Reply-To: <38971@nixpkgs.nixlore.dev>
References: <38971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38971#issuecomment-381435562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38971&attempt_id=9c312629-64fb-4fec-9493-aee59024f818)

Attempted: python3Packages.Theano, python2Packages.Theano, python27Packages.libgpuarray, python3Packages.libgpuarray, clblas

Partial log (click to expand)
```
  ^~~~~~~
acquired default
acquired Global_A
building of '/nix/store/g9ccyb85m5kxbfb3gy26840d90qxsf9k-python2.7-Cython-0.28.1.drv' timed out after 3600 seconds
building of '/nix/store/l60jan1mgs2yd0lnkmsprzjapx4rynv9-python3.6-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qvqv66l4irjx0q8is7r5s8gqas31wx44-python2.7-libgpuarray-0.7.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sa9kks3cph0dl1ak04azzzp9ln0m9hsv-python3.6-libgpuarray-0.7.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vvq3v4s85dyrv8qwz7ajw2d9inaqcwvq-python2.7-Theano-1.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/grwj7zyg7nwvwwgglgr6w4jgcrpfk9ac-python3.6-Theano-1.0.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/grwj7zyg7nwvwwgglgr6w4jgcrpfk9ac-python3.6-Theano-1.0.1.drv', '/nix/store/qvqv66l4irjx0q8is7r5s8gqas31wx44-python2.7-libgpuarray-0.7.5.drv', '/nix/store/sa9kks3cph0dl1ak04azzzp9ln0m9hsv-python3.6-libgpuarray-0.7.5.drv', '/nix/store/vvq3v4s85dyrv8qwz7ajw2d9inaqcwvq-python2.7-Theano-1.0.1.drv' failed
```
