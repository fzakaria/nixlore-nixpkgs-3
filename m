From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matrix-client: 0.2.0 -> 0.3.2
Date: Tue, 03 Jul 2018 14:48:23 +0000
Message-ID: <42915.c402183933@nixpkgs.nixlore.dev>
In-Reply-To: <42915@nixpkgs.nixlore.dev>
References: <42915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42915#issuecomment-402183933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42915&attempt_id=3a1980f0-c258-49d1-993f-332d88e8a235)

Attempted: python2.pkgs.matrix-client, python3.pkgs.matrix-client

Partial log (click to expand)
```
platform linux -- Python 3.6.5, pytest-3.6.2, py-1.5.3, pluggy-0.6.0
rootdir: /build/matrix_client-0.3.2, inifile: setup.cfg
collected 37 items

test/api_test.py ..................                                      [ 48%]
test/client_test.py ...................                                  [100%]

========================== 37 passed in 2.50 seconds ===========================
/nix/store/nnj59f0xymsf399w1ccr7qbj2bmgcvv0-python2.7-matrix_client-0.3.2
/nix/store/fs2mf4bf3gdrnm2sxy483nv7p1gp3kab-python3.6-matrix_client-0.3.2
```
