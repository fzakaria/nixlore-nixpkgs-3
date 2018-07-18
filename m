From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpair: init at 2016-07-05
Date: Wed, 18 Jul 2018 08:24:36 +0000
Message-ID: <43722.c405851459@nixpkgs.nixlore.dev>
In-Reply-To: <43722@nixpkgs.nixlore.dev>
References: <43722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43722#issuecomment-405851459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43722&attempt_id=809e3fb0-be4a-48f1-a54d-826da60befef)

Attempted: pythonPackages.fastpair, python3Packages.fastpair

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux -- Python 3.6.6, pytest-3.6.2, py-1.5.3, pluggy-0.6.0
rootdir: /build/source, inifile:
collected 12 items

fastpair/test/test_fastpair.py ............                              [100%]

========================== 12 passed in 5.65 seconds ===========================
/nix/store/1mf4ha9m212wn4zb1m3l0q1402wip8ns-python2.7-fastpair-2016-07-05
/nix/store/yd6is3glfcmgk1r1mss14jzsni7fw38v-python3.6-fastpair-2016-07-05
```
