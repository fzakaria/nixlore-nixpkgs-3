From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geojson: init at 2.3.0
Date: Sat, 19 May 2018 10:15:43 +0000
Message-ID: <40762.c390395091@nixpkgs.nixlore.dev>
In-Reply-To: <40762@nixpkgs.nixlore.dev>
References: <40762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40762#issuecomment-390395091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40762&attempt_id=e7368ef1-482e-47a2-bea6-e320aff567a7)

Attempted: python.pkgs.geojson, python3.pkgs.geojson

Partial log (click to expand)
```
test_valid_point_with_elevation (test_validation.TestValidationPoint) ... ok
test_invalid_polygon (test_validation.TestValidationPolygon) ... ok
test_valid_polygon (test_validation.TestValidationPolygon) ... ok
/private/tmp/nix-build-python3.6-geojson-2.3.0.drv-0/geojson-2.3.0/README.rst
Doctest: README.rst ... ok

----------------------------------------------------------------------
Ran 58 tests in 0.011s

OK
```
