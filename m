From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dependency-injector: init at 3.13.1
Date: Sat, 01 Sep 2018 11:38:03 +0000
Message-ID: <45871.c417853514@nixpkgs.nixlore.dev>
In-Reply-To: <45871@nixpkgs.nixlore.dev>
References: <45871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45871#issuecomment-417853514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45871&attempt_id=a8fd01dd-22f0-4104-a7b6-efea31a26628)

Attempted: python2.pkgs.dependency-injector, python3.pkgs.dependency-injector

Partial log (click to expand)
```
running build_ext
copying build/lib.linux-x86_64-3.6/dependency_injector/containers.cpython-36m-x86_64-linux-gnu.so -> src/dependency_injector
copying build/lib.linux-x86_64-3.6/dependency_injector/providers.cpython-36m-x86_64-linux-gnu.so -> src/dependency_injector

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/wxzp3679gl3p5qqlrqfky9n39fwn1a2l-python2.7-dependency-injector-3.13.1
/nix/store/y6bl1pl38gy4bx65g4q4c81sb2kzfm9n-python3.6-dependency-injector-3.13.1
```
