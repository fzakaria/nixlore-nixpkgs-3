From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix packages broken by python-dateutil bump
Date: Fri, 29 Jun 2018 18:33:49 +0000
Message-ID: <42782.c401438181@nixpkgs.nixlore.dev>
In-Reply-To: <42782@nixpkgs.nixlore.dev>
References: <42782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42782#issuecomment-401438181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42782&attempt_id=a0c71b6a-532a-4e67-a4cf-0ea207012b8c)

Attempted: khal, papis, radicale

Partial log (click to expand)
```
  File "/nix/store/j75wjn09qs81q015x4imjlylb12lqh23-python3.6-pytest-3.6.2/lib/python3.6/site-packages/_pytest/fixtures.py", line 900, in __call__
    "fixture is being applied more than once to the same function"
ValueError: fixture is being applied more than once to the same function
ERROR: could not load /build/source/tests/conftest.py

builder for '/nix/store/7avgrllswk39z92rn0dmmi3cpdkjrhqb-python3.6-pytest-httpbin-0.3.0.drv' failed with exit code 4
cannot build derivation '/nix/store/j6c1bsjix05ngvc2bz879wi7mcszspka-python3.6-vcrpy-1.12.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h6cc7ncxsnwjffih8g8pxwzg76rs12l5-python3.6-habanero-0.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/df7g9acjvmmnw1pacw17akvgjqmxnl57-papis-0.5.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/df7g9acjvmmnw1pacw17akvgjqmxnl57-papis-0.5.3.drv' failed
```
