From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Tue, 11 Sep 2018 12:23:59 +0000
Message-ID: <45644.c420254973@nixpkgs.nixlore.dev>
In-Reply-To: <45644@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#issuecomment-420254973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45644&attempt_id=0295b9ba-0768-4129-8fb8-559466839e7a)

Attempted: python3.pkgs.rlp

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.rlp

Partial log (click to expand)
```
tests/test_lazy.py ............                                          [ 47%]
tests/test_raw_sedes.py .......                                          [ 49%]
tests/test_sedes.py ...................                                  [ 55%]
tests/test_serializable.py ............................................. [ 69%]
..........................                                               [ 77%]
tests/test_text_sedes.py ............................................... [ 92%]
........................                                                 [100%]

==================== 306 passed, 12 skipped in 2.48 seconds ====================
/nix/store/pwnnh28fbk7af2k5ii3il6f88sdw54xw-python3.6-rlp-1.0.2
```
