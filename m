From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.google_api_core: 1.3.0 -> 1.5.0
Date: Wed, 24 Oct 2018 18:10:08 +0000
Message-ID: <49062.c432768875@nixpkgs.nixlore.dev>
In-Reply-To: <49062@nixpkgs.nixlore.dev>
References: <49062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49062#issuecomment-432768875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49062&attempt_id=58ac2f01-da64-408d-8a69-4bdcf5899e4b)

Attempted: python36Packages.google_api_core

Partial log (click to expand)
```
tests/unit/future/test_polling.py ........                               [ 92%]
tests/unit/gapic/test_client_info.py .....                               [ 94%]
tests/unit/gapic/test_config.py .                                        [ 94%]
tests/unit/gapic/test_method.py ..........                               [ 97%]
tests/unit/gapic/test_routing_header.py ..                               [ 98%]
tests/unit/operations_v1/test_operations_client.py ....                  [100%]

==================== 287 passed, 1 skipped in 8.11 seconds =====================
pytestcachePhase
/nix/store/03vp50v7mg40kfalkfh2ys03yd6niv5q-python3.6-google-api-core-1.5.0
```
