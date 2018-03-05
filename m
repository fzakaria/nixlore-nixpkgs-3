From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pillow: Fix build on non-NixOS systems
Date: Mon, 05 Mar 2018 23:12:11 +0000
Message-ID: <36323.c370601363@nixpkgs.nixlore.dev>
In-Reply-To: <36323@nixpkgs.nixlore.dev>
References: <36323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36323#issuecomment-370601363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36323&attempt_id=b130694e-44bf-4915-85c2-4be77999b63c)

Partial log (click to expand)
```
Tests/test_util.py::TestUtil::test_is_directory PASSED                   [ 99%]
Tests/test_util.py::TestUtil::test_is_not_directory PASSED               [ 99%]
Tests/test_util.py::TestUtil::test_is_not_path PASSED                    [ 99%]
Tests/test_util.py::TestUtil::test_is_not_string_type PASSED             [ 99%]
Tests/test_util.py::TestUtil::test_is_path PASSED                        [ 99%]
Tests/test_util.py::TestUtil::test_is_string_type PASSED                 [100%]

=================== 935 passed, 109 skipped in 52.77 seconds ===================
/nix/store/7vjpszr2sg0ifwnpsyk7nxgig5ddy22i-python2.7-Pillow-5.0.0
/nix/store/nb6qpi1z4fy7cx0wkynfijb1c9k1pvz9-python3.6-Pillow-5.0.0
```
