From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dependency-injector: init at 3.13.1
Date: Sat, 01 Sep 2018 11:38:37 +0000
Message-ID: <45871.c417853547@nixpkgs.nixlore.dev>
In-Reply-To: <45871@nixpkgs.nixlore.dev>
References: <45871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45871#issuecomment-417853547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45871&attempt_id=908efc77-60e0-4d47-a03a-ad31e0e5b7b8)

Attempted: python2.pkgs.dependency-injector, python3.pkgs.dependency-injector

Partial log (click to expand)
```
running build_ext
copying build/lib.linux-aarch64-3.6/dependency_injector/containers.cpython-36m-aarch64-linux-gnu.so -> src/dependency_injector
copying build/lib.linux-aarch64-3.6/dependency_injector/providers.cpython-36m-aarch64-linux-gnu.so -> src/dependency_injector

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/00aspi2kl4k5468yanlgf8can6g96ckl-python2.7-dependency-injector-3.13.1
/nix/store/r7105s9gsimn903qw3xdcbb686blbfx9-python3.6-dependency-injector-3.13.1
```
