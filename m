From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.google_api_core: 1.3.0 -> 1.5.0
Date: Wed, 24 Oct 2018 18:22:35 +0000
Message-ID: <49062.c432773207@nixpkgs.nixlore.dev>
In-Reply-To: <49062@nixpkgs.nixlore.dev>
References: <49062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49062#issuecomment-432773207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49062&attempt_id=6e38ef20-7c49-4a34-8390-ca0bf6005451)

Attempted: python36Packages.google_api_core

Partial log (click to expand)
```
tests/unit/future/test_polling.py ........                               [ 92%]
tests/unit/gapic/test_client_info.py .....                               [ 94%]
tests/unit/gapic/test_config.py .                                        [ 94%]
tests/unit/gapic/test_method.py ..........                               [ 97%]
tests/unit/gapic/test_routing_header.py ..                               [ 98%]
tests/unit/operations_v1/test_operations_client.py ....                  [100%]

==================== 287 passed, 1 skipped in 7.73 seconds =====================
pytestcachePhase
/nix/store/3d38bsqjdxxmajn88a7bq7lr353xi0d6-python3.6-google-api-core-1.5.0
```
