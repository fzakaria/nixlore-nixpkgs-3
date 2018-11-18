From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.google_api_core: 1.5.0 -> 1.5.2
Date: Sun, 18 Nov 2018 23:23:23 +0000
Message-ID: <50640.c439735559@nixpkgs.nixlore.dev>
In-Reply-To: <50640@nixpkgs.nixlore.dev>
References: <50640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50640#issuecomment-439735559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50640&attempt_id=7f0623bc-6f5d-4b3c-8b79-688d262618e3)

Attempted: python36Packages.google_api_core

Partial log (click to expand)
```
tests/unit/future/test_polling.py .........                              [ 92%]
tests/unit/gapic/test_client_info.py .....                               [ 93%]
tests/unit/gapic/test_config.py .                                        [ 94%]
tests/unit/gapic/test_method.py ..........                               [ 97%]
tests/unit/gapic/test_routing_header.py ...                              [ 98%]
tests/unit/operations_v1/test_operations_client.py ....                  [100%]

==================== 289 passed, 1 skipped in 17.08 seconds ====================
pytestcachePhase
/nix/store/7fpxxam3wnmwnb0g1scrn5d6w97d5110-python3.6-google-api-core-1.5.2
```
