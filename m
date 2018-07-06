From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matrix-client: 0.2.0 -> 0.3.2
Date: Fri, 06 Jul 2018 16:04:43 +0000
Message-ID: <42915.c403076951@nixpkgs.nixlore.dev>
In-Reply-To: <42915@nixpkgs.nixlore.dev>
References: <42915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42915#issuecomment-403076951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42915&attempt_id=b0ed70df-bb32-4c38-a858-8cb42f2d2ebd)

Attempted: python2.pkgs.matrix-client, python3.pkgs.matrix-client

Partial log (click to expand)
```
platform linux -- Python 3.6.5, pytest-3.6.2, py-1.5.3, pluggy-0.6.0
rootdir: /build/matrix_client-0.3.2, inifile: setup.cfg
collected 37 items

test/api_test.py ..................                                      [ 48%]
test/client_test.py ...................                                  [100%]

========================== 37 passed in 2.36 seconds ===========================
/nix/store/h155ry8hgy66ylksi3jvhpd45yz3z7pq-python2.7-matrix_client-0.3.2
/nix/store/iifhy2ip24wzlxq4k3hb2nci6pimmvxf-python3.6-matrix_client-0.3.2
```
