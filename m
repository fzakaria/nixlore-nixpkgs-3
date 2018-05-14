From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.1 -> 0.6.3
Date: Mon, 14 May 2018 03:04:43 +0000
Message-ID: <40469.c388684261@nixpkgs.nixlore.dev>
In-Reply-To: <40469@nixpkgs.nixlore.dev>
References: <40469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40469#issuecomment-388684261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40469&attempt_id=8a6806c0-750d-4de4-a98b-3eb88c715478)

Attempted: xonsh

Partial log (click to expand)
```
tests/test_xoreutils.py ......                                           [ 99%]
tests/aliases/test_source.py ..                                          [100%]

=============================== warnings summary ===============================
None
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
===== 3001 passed, 18 skipped, 4 deselected, 1 warnings in 178.52 seconds ======
/nix/store/zcx17pzn585xba145hagnaiqwm91926y-xonsh-0.6.3
```
