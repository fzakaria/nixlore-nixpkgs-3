From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages: major updates
Date: Sun, 22 Jul 2018 16:32:49 +0000
Message-ID: <43969.c406879736@nixpkgs.nixlore.dev>
In-Reply-To: <43969@nixpkgs.nixlore.dev>
References: <43969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43969#issuecomment-406879736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43969&attempt_id=88663b75-0ddc-49b4-a362-df354d0202b5)

Attempted: pipenv, python

Partial log (click to expand)
```
writing manifest file 'Arpeggio.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
cannot build derivation '/nix/store/gk3famk939acd32rkwy7sqm6g0wf6kv5-python3.6-parver-0.1.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/m0dvg64a1y6018h8985y38sqlyk4r33w-pipenv-2018.7.1.drv': 4 dependencies couldn't be built
error: build of '/nix/store/m0dvg64a1y6018h8985y38sqlyk4r33w-pipenv-2018.7.1.drv' failed
```
