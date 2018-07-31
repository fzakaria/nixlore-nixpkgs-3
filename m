From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.python-jose: 2.0.2 -> 3.0.0
Date: Tue, 31 Jul 2018 23:06:04 +0000
Message-ID: <44261.c409396249@nixpkgs.nixlore.dev>
In-Reply-To: <44261@nixpkgs.nixlore.dev>
References: <44261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44261#issuecomment-409396249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44261&attempt_id=845c158e-0f08-4b3d-a886-1fb7268c16b2)

Attempted: python.pkgs.python-jose

Partial log (click to expand)
```
tests/test_utils.py ..                                                   [ 53%]
tests/algorithms/test_EC.py .........................                    [ 67%]
tests/algorithms/test_HMAC.py ...                                        [ 68%]
tests/algorithms/test_RSA.py ........................................... [ 93%]
.......                                                                  [ 97%]
tests/algorithms/test_base.py ..                                         [ 98%]
tests/rfc/test_rfc7520.py ...                                            [100%]

========================== 177 passed in 9.64 seconds ==========================
/nix/store/p3hhg6qnjs0cian2gw77cm575gzblzww-python2.7-python-jose-3.0.0
```
