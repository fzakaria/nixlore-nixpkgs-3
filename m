From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geojson: init at 2.3.0
Date: Sat, 19 May 2018 10:15:57 +0000
Message-ID: <40762.c390395100@nixpkgs.nixlore.dev>
In-Reply-To: <40762@nixpkgs.nixlore.dev>
References: <40762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40762#issuecomment-390395100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40762&attempt_id=3bf9e921-8e65-418d-bf87-0b3a99ca24d1)

Attempted: python.pkgs.geojson, python3.pkgs.geojson

Partial log (click to expand)
```
test_encode_nested (test_geo_interface.EncodingDecodingTest) ... ok
test_invalid (test_geo_interface.EncodingDecodingTest) ... ok
test_mapping (test_geo_interface.EncodingDecodingTest) ... ok
/build/geojson-2.3.0/README.rst
Doctest: README.rst ... ok

----------------------------------------------------------------------
Ran 58 tests in 0.008s

OK
```
