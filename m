From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zeep: fix build
Date: Thu, 09 Aug 2018 22:14:22 +0000
Message-ID: <44843.c411915107@nixpkgs.nixlore.dev>
In-Reply-To: <44843@nixpkgs.nixlore.dev>
References: <44843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44843#issuecomment-411915107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44843&attempt_id=653430f6-5e39-435f-a07c-70081f51c694)

Attempted: python27Packages.zeep

Partial log (click to expand)
```
tests/test_xsd_union.py ..                                               [ 88%]
tests/test_xsd_validation.py ..                                          [ 89%]
tests/test_xsd_valueobjects.py .....................                     [ 93%]
tests/test_xsd_visitor.py ......................                         [ 99%]
tests/integration/test_hello_world_recursive.py .                        [ 99%]
tests/integration/test_http_post.py ..                                   [ 99%]
tests/integration/test_recursive_schema.py .                             [100%]

========================== 429 passed in 4.91 seconds ==========================
/nix/store/zwl18rs42klk93mdm1z3h0grg3gw280a-python2.7-zeep-3.0.0
```
