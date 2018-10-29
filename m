From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hypothesis: 3.79.3 -> 3.81.0
Date: Mon, 29 Oct 2018 17:48:12 +0000
Message-ID: <49393.c434010656@nixpkgs.nixlore.dev>
In-Reply-To: <49393@nixpkgs.nixlore.dev>
References: <49393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49393#issuecomment-434010656
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49393&attempt_id=58e57b42-b6bc-41a9-a1cc-e9ca96c5c01e)

Attempted: python2Packages.hypothesis, python3Packages.hypothesis, python2Packages.pytest, python3Packages.pytest

Partial log (click to expand)
```
1.32s call     hypothesis-python/tests/cover/test_charmap.py::test_reload_charmap
1.31s call     hypothesis-python/tests/cover/test_charmap.py::test_recreate_charmap
1.28s call     hypothesis-python/tests/cover/test_reproduce_failure.py::test_encoding_loop
1.18s call     hypothesis-python/tests/cover/test_charmap.py::test_regenerate_broken_charmap_file
=================== 1752 passed, 2 skipped in 171.59 seconds ===================
pytestcachePhase
/nix/store/b59yczpl33ww4i9knba4223mrmngxqci-python2.7-hypothesis-3.81.0
/nix/store/yv721fw6qg86h7h0ag6azz6gihpv4vda-python3.7-hypothesis-3.81.0
/nix/store/7h6n6avj9bhij8b278z13fgc4wsrr5w4-python2.7-pytest-3.9.2
/nix/store/sr5gf70s0ghw01wa5s5vsd056sm36lg6-python3.7-pytest-3.9.2
```
