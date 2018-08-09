From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zeep: fix build
Date: Thu, 09 Aug 2018 22:17:36 +0000
Message-ID: <44843.c411915877@nixpkgs.nixlore.dev>
In-Reply-To: <44843@nixpkgs.nixlore.dev>
References: <44843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44843#issuecomment-411915877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44843&attempt_id=ce4dc22a-f3dd-48ac-94a3-41e3ba19ec55)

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

========================= 429 passed in 197.02 seconds =========================
/nix/store/4gf78s81xc2nkcbj580zy1w0w7cmkzjb-python2.7-zeep-3.0.0
```
