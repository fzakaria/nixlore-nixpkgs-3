From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests-unixsocket: init at 0.1.5
Date: Mon, 19 Mar 2018 10:24:51 +0000
Message-ID: <35056.c374165324@nixpkgs.nixlore.dev>
In-Reply-To: <35056@nixpkgs.nixlore.dev>
References: <35056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35056#issuecomment-374165324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35056&attempt_id=06ae39f3-ae95-45e3-86ec-21603af83576)

Attempted: python2.pkgs.requests-unixsocket, python3.pkgs.requests-unixsocket

Partial log (click to expand)
```

setup.py .                                                               [ 10%]
requests_unixsocket/__init__.py .                                        [ 20%]
requests_unixsocket/adapters.py .                                        [ 30%]
requests_unixsocket/testutils.py .                                       [ 40%]
requests_unixsocket/tests/test_requests_unixsocket.py ......             [100%]

========================== 10 passed in 1.75 seconds ===========================
/nix/store/11phly3dkfn907gz4shghy2v5hczgp6k-python2.7-requests-unixsocket-0.1.5
/nix/store/aj03pignpj8mv00xlx9f0rjhchnm3m9z-python3.6-requests-unixsocket-0.1.5
```
