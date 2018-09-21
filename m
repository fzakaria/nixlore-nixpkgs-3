From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dependency-injector: 3.13.1 -> 3.13.2
Date: Fri, 21 Sep 2018 17:39:29 +0000
Message-ID: <47139.c423616704@nixpkgs.nixlore.dev>
In-Reply-To: <47139@nixpkgs.nixlore.dev>
References: <47139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47139#issuecomment-423616704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47139&attempt_id=c3cf7c49-c805-444d-80f4-b62cb6cae418)

Attempted: python27Packages.dependency-injector, python36Packages.dependency-injector

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/8hq6xbbyw5rjrmrbhiv03k5cwk1shm68-python3.6-dependency-injector-3.13.2/lib
patching script interpreter paths in /nix/store/8hq6xbbyw5rjrmrbhiv03k5cwk1shm68-python3.6-dependency-injector-3.13.2
running install tests
.............................................................................................................................................................................................................................................................................................................................................................................................................
----------------------------------------------------------------------
Ran 397 tests in 0.040s

OK
/nix/store/d7k1cmqfic5myqhwngcsxsq6ipnxsar0-python2.7-dependency-injector-3.13.2
/nix/store/8hq6xbbyw5rjrmrbhiv03k5cwk1shm68-python3.6-dependency-injector-3.13.2
```
