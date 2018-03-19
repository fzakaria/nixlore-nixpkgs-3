From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests-unixsocket: init at 0.1.5
Date: Mon, 19 Mar 2018 10:25:22 +0000
Message-ID: <35056.c374165477@nixpkgs.nixlore.dev>
In-Reply-To: <35056@nixpkgs.nixlore.dev>
References: <35056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35056#issuecomment-374165477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35056&attempt_id=dcf1a8dd-c2c3-45d4-919d-0682ed77b296)

Attempted: python2.pkgs.requests-unixsocket, python3.pkgs.requests-unixsocket

Partial log (click to expand)
```

setup.py .                                                               [ 10%]
requests_unixsocket/__init__.py .                                        [ 20%]
requests_unixsocket/adapters.py .                                        [ 30%]
requests_unixsocket/testutils.py .                                       [ 40%]
requests_unixsocket/tests/test_requests_unixsocket.py ......             [100%]

========================== 10 passed in 2.47 seconds ===========================
/nix/store/hm74pras5q2nlq41pqqgzjzd25fqjwp2-python2.7-requests-unixsocket-0.1.5
/nix/store/41zfv6000q7sfh7cgrs4w77cq5gzl67j-python3.6-requests-unixsocket-0.1.5
```
