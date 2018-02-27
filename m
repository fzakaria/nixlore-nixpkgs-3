From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib: 1.2.15.3 -> 3.1
Date: Tue, 27 Feb 2018 15:54:51 +0000
Message-ID: <35697.c368925994@nixpkgs.nixlore.dev>
In-Reply-To: <35697@nixpkgs.nixlore.dev>
References: <35697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35697#issuecomment-368925994
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35697&attempt_id=a2356192-4c4b-4e7e-b18e-aec8953a232d)

Partial log (click to expand)
```
Test suite tests: FAIL
Test suite logged to: dist/test/happy-1.19.9-tests.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for '/nix/store/42xjyn4fg2ys0fyg8sf03mi1i5m7kd54-happy-1.19.9.drv' failed with exit code 1
cannot build derivation '/nix/store/qfyhqlbylfpp6v7c1s89w9pfbxmyghf6-alex-3.2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/al43vsx98wwmn8s94iyq2lgg9sx3rrrz-ghc-8.2.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/98idnyv2crr3pplwkxjssqabzdvl1m59-hscolour-1.24.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fkvidgky08bhd1nawpp98v8kkh7c40n1-bindings-DSL-1.0.24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i4jqb821zf6dpg8cf62ad1b5ig2aisla-bindings-hamlib-0.1.0.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/i4jqb821zf6dpg8cf62ad1b5ig2aisla-bindings-hamlib-0.1.0.0.drv' failed
```
