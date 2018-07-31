From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.python-jose: 2.0.2 -> 3.0.0
Date: Tue, 31 Jul 2018 23:06:25 +0000
Message-ID: <44261.c409396328@nixpkgs.nixlore.dev>
In-Reply-To: <44261@nixpkgs.nixlore.dev>
References: <44261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44261#issuecomment-409396328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44261&attempt_id=d9d3e00a-74a5-4d0a-9e48-cb9fbffdb9c1)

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

========================= 177 passed in 56.99 seconds ==========================
/nix/store/kk7m6mxxv4pl4mffi4sqn8jhbwvwlngd-python2.7-python-jose-3.0.0
```
