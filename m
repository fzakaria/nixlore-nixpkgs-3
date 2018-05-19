From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geojson: init at 2.3.0
Date: Sat, 19 May 2018 10:15:58 +0000
Message-ID: <40762.c390395102@nixpkgs.nixlore.dev>
In-Reply-To: <40762@nixpkgs.nixlore.dev>
References: <40762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40762#issuecomment-390395102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40762&attempt_id=60770dd8-40b3-499e-9ab9-b8fe2a9a01e7)

Attempted: python.pkgs.geojson, python3.pkgs.geojson

Partial log (click to expand)
```
test_valid_polygon (test_validation.TestValidationPolygon) ... ok
/build/geojson-2.3.0/README.rst
Doctest: README.rst ... ok

/nix/store/fjdshnrsvnis2hfkgin66xlmijsc1k6k-python2.7-geojson-2.3.0
/nix/store/9h1x84psnmj89ai4pqjkrzkp02rq8kms-python3.6-geojson-2.3.0
----------------------------------------------------------------------
Ran 58 tests in 0.057s

OK
```
