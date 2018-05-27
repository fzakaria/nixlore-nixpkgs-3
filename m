From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.keyring: 12.0.2 -> 12.2.1
Date: Sun, 27 May 2018 17:05:17 +0000
Message-ID: <41142.c392347787@nixpkgs.nixlore.dev>
In-Reply-To: <41142@nixpkgs.nixlore.dev>
References: <41142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41142#issuecomment-392347787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41142&attempt_id=ad6a413c-cc30-4310-bb6a-06d8c178d14a)

Attempted: python2.pkgs.keyring, python3.pkgs.keyring

Partial log (click to expand)
```
keyring/tests/backends/test_kwallet.py .ssssssssssssssssss               [ 89%]
keyring/util/__init__.py ..                                              [ 91%]
keyring/util/escape.py .                                                 [ 93%]
keyring/util/platform_.py .                                              [ 94%]
keyring/util/properties.py ...                                           [ 97%]
tests/test_packaging.py ..                                               [100%]

==================== 41 passed, 46 skipped in 12.48 seconds ====================
/nix/store/k7kx01fhzmwdx6r48m6y77pkxw2a17zh-python2.7-keyring-12.2.1
/nix/store/c4wg3qkqlyffaiwzm7xdgkw75yf1ycr4-python3.6-keyring-12.2.1
```
