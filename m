From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Tue, 11 Sep 2018 12:25:00 +0000
Message-ID: <45644.c420255284@nixpkgs.nixlore.dev>
In-Reply-To: <45644@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#issuecomment-420255284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45644&attempt_id=9319b9e9-fc1e-4e4f-83a0-574e4c82fae5)

Attempted: python3.pkgs.rlp

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.rlp

Partial log (click to expand)
```
tests/test_lazy.py ............                                          [ 47%]
tests/test_raw_sedes.py .......                                          [ 49%]
tests/test_sedes.py ...................                                  [ 55%]
tests/test_serializable.py ............................................. [ 69%]
..........................                                               [ 77%]
tests/test_text_sedes.py ............................................... [ 92%]
........................                                                 [100%]

=================== 306 passed, 12 skipped in 11.39 seconds ====================
/nix/store/jxbv2y5q2sywmwsl3yq265qdzdyqk8rr-python3.6-rlp-1.0.2
```
