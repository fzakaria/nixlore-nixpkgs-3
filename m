From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Tue, 27 Nov 2018 15:30:30 +0000
Message-ID: <51080.c442100914@nixpkgs.nixlore.dev>
In-Reply-To: <51080@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#issuecomment-442100914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51080&attempt_id=6ffa78b1-a591-42df-92ae-0ad4e8d91f55)

Attempted: python2.pkgs.astunparse, python3.pkgs.astunparse, python2.pkgs.nbval, python3.pkgs.nbval, python2.pkgs.multiset, python3.pkgs.multiset, python2.pkgs.matchpy, python3.pkgs.matchpy, python2.pkgs.hopcroftkarp, python3.pkgs.hopcroftkarp

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.uarray, python3.pkgs.uarray

Partial log (click to expand)
```
    names, values = obj.parametrize.args
  /build/matchpy-0.4.6/tests/test_matching.py:865: RemovedInPytest4Warning: MarkInfo objects are deprecated as they contain merged marks which are hard to deal with correctly.
  Please use node.get_closest_marker(name) or node.iter_markers(name).
  Docs: https://docs.pytest.org/en/latest/mark.html#updating-code
    names, values = obj.parametrize.args

-- Docs: https://docs.pytest.org/en/latest/warnings.html
======== 2171 passed, 6 skipped, 7 xfailed, 21 warnings in 7.71 seconds ========
pytestcachePhase
error: build of '/nix/store/bvl4x30pjpd40zfafxb6y4s3vz52f6kf-python2.7-matchpy-0.4.6.drv' failed
```
