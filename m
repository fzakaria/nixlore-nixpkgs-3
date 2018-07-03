From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matrix-client: 0.2.0 -> 0.3.2
Date: Tue, 03 Jul 2018 14:48:16 +0000
Message-ID: <42915.c402183897@nixpkgs.nixlore.dev>
In-Reply-To: <42915@nixpkgs.nixlore.dev>
References: <42915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42915#issuecomment-402183897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42915&attempt_id=4bdfb4b5-9f6e-40d5-abf5-feec96a169fb)

Attempted: python2.pkgs.matrix-client, python3.pkgs.matrix-client

Partial log (click to expand)
```
platform linux -- Python 3.6.5, pytest-3.6.2, py-1.5.3, pluggy-0.6.0
rootdir: /build/matrix_client-0.3.2, inifile: setup.cfg
collected 37 items

test/api_test.py ..................                                      [ 48%]
test/client_test.py ...................                                  [100%]

========================== 37 passed in 0.71 seconds ===========================
/nix/store/i6gn8j3fx4ff31w3558jiynrickgn867-python2.7-matrix_client-0.3.2
/nix/store/pfbh8ip5n2ihikhscajrircv7xmbslgr-python3.6-matrix_client-0.3.2
```
