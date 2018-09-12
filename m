From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.BTrees: fix build
Date: Wed, 12 Sep 2018 23:49:08 +0000
Message-ID: <46588.c420835540@nixpkgs.nixlore.dev>
In-Reply-To: <46588@nixpkgs.nixlore.dev>
References: <46588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46588#issuecomment-420835540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46588&attempt_id=bc324ef6-ebe9-445a-b113-3d60e98ea180)

Attempted: vulnix

Partial log (click to expand)
```
----------------------------------------------------------------------
Ran 1164 tests in 104.762s

FAILED (failures=3)
Test failed: <unittest.runner.TextTestResult run=1164 errors=0 failures=3>
error: Test failed: <unittest.runner.TextTestResult run=1164 errors=0 failures=3>
builder for '/nix/store/1xcp0wwcsjylb3h06f043asgl0528bgc-python3.6-ZODB-5.4.0.drv' failed with exit code 1
copying path '/nix/store/psi62i0ib6kn3x4gbhdw44h3jb4a1rpz-ronn-0.7.3' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/6iiikaly0yha7fsvsls3853cdp85yr9v-vulnix-1.7.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6iiikaly0yha7fsvsls3853cdp85yr9v-vulnix-1.7.1.drv' failed
```
