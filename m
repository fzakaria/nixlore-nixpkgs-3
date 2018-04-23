From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.0 -> 0.6.1
Date: Mon, 23 Apr 2018 08:19:59 +0000
Message-ID: <39359.c383493302@nixpkgs.nixlore.dev>
In-Reply-To: <39359@nixpkgs.nixlore.dev>
References: <39359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39359#issuecomment-383493302
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39359&attempt_id=61e3a717-001b-40dc-a379-a437d9c6bd61)

Attempted: xonsh

Partial log (click to expand)
```
tests/test_xoreutils.py ......                                           [ 99%]
tests/aliases/test_source.py ..                                          [100%]

=============================== warnings summary ===============================
None
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
====== 3004 passed, 18 skipped, 4 deselected, 1 warnings in 38.80 seconds ======
/nix/store/3z3d6ffgqbdgfy4mqkzn99kcdkijkmls-xonsh-0.6.1
```
