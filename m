From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.python-jsonrpc-server: 0.0.1 -> 0.0.2
Date: Wed, 24 Oct 2018 04:40:31 +0000
Message-ID: <48941.c432510497@nixpkgs.nixlore.dev>
In-Reply-To: <48941@nixpkgs.nixlore.dev>
References: <48941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48941#issuecomment-432510497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48941&attempt_id=30fba9c8-2528-49f2-bfbd-cd9aed1d9338)

Attempted: python36Packages.python-jsonrpc-server

Partial log (click to expand)
```
test/__init__.py             0      0   100%
test/test_endpoint.py      120      4    97%
test/test_streams.py        37      0   100%
--------------------------------------------
TOTAL                      423     39    91%
Coverage HTML written to dir htmlcov

========================== 26 passed in 0.62 seconds ===========================
pytestcachePhase
/nix/store/bkczd8yxgx2a3yjmn7lgvravzif49w67-python3.6-python-jsonrpc-server-0.0.2
```
