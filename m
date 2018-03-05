From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-mock: 1.7.0 -> 1.7.1
Date: Mon, 05 Mar 2018 09:49:57 +0000
Message-ID: <36328.c370365356@nixpkgs.nixlore.dev>
In-Reply-To: <36328@nixpkgs.nixlore.dev>
References: <36328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36328#issuecomment-370365356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36328&attempt_id=43d43814-218a-46e6-b786-5669a4317075)

Partial log (click to expand)
```
running=/nix/store/lvyjha5gq7a0dllynjj9i21fk88kvs88-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /private/tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0/tmpen14fk8c
running=/nix/store/lvyjha5gq7a0dllynjj9i21fk88kvs88-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /private/tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0/tmp9n21pok0
running=/nix/store/lvyjha5gq7a0dllynjj9i21fk88kvs88-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /private/tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0/tmpwn7g_4x7
Ran 114 tests in 0.486s
PASSED (id=0)
building of '/nix/store/h8fxgipps2qqmn3yx3cr71pqvny0czn2-python3.6-aiohttp-2.3.10.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/yblv7bdq4znv9hx659d7dxdmchazq8fq-python3.6-aiohttp-cors-0.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ygl9h1hsmyi92x7z5bcab68aclq94dj7-python3.6-pytest-aiohttp-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xd96sb1d6c9jg3lkxrp6pyf98pz7qf02-homeassistant-0.63.3.drv': 3 dependencies couldn't be built
error: build of '/nix/store/xd96sb1d6c9jg3lkxrp6pyf98pz7qf02-homeassistant-0.63.3.drv' failed
```
