From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.google_api_core: 1.5.0 -> 1.5.2
Date: Sun, 18 Nov 2018 23:22:51 +0000
Message-ID: <50640.c439735535@nixpkgs.nixlore.dev>
In-Reply-To: <50640@nixpkgs.nixlore.dev>
References: <50640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50640#issuecomment-439735535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50640&attempt_id=10ba6785-b5d8-4975-bf35-c3d394dba181)

Attempted: python36Packages.google_api_core

Partial log (click to expand)
```
tests/unit/future/test_polling.py .........                              [ 92%]
tests/unit/gapic/test_client_info.py .....                               [ 93%]
tests/unit/gapic/test_config.py .                                        [ 94%]
tests/unit/gapic/test_method.py ..........                               [ 97%]
tests/unit/gapic/test_routing_header.py ...                              [ 98%]
tests/unit/operations_v1/test_operations_client.py ....                  [100%]

==================== 289 passed, 1 skipped in 16.87 seconds ====================
pytestcachePhase
/nix/store/0yw06mql5rfa6zj50v60r81k4gbsmlps-python3.6-google-api-core-1.5.2
```
