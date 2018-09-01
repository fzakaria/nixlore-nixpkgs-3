From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dependency-injector: init at 3.13.1
Date: Sat, 01 Sep 2018 11:37:58 +0000
Message-ID: <45871.c417853509@nixpkgs.nixlore.dev>
In-Reply-To: <45871@nixpkgs.nixlore.dev>
References: <45871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45871#issuecomment-417853509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45871&attempt_id=c017a7cb-a6a0-4fa9-8014-6b7be57c17ec)

Attempted: python2.pkgs.dependency-injector, python3.pkgs.dependency-injector

Partial log (click to expand)
```
running build_ext
copying build/lib.macosx-10.6-x86_64-3.6/dependency_injector/containers.cpython-36m-darwin.so -> src/dependency_injector
copying build/lib.macosx-10.6-x86_64-3.6/dependency_injector/providers.cpython-36m-darwin.so -> src/dependency_injector

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/7xzihvdw9y5r0y738v7rzyypfl26h76i-python2.7-dependency-injector-3.13.1
/nix/store/6xix3c9ajx387kdl37mjqi8x157y8vbk-python3.6-dependency-injector-3.13.1
```
