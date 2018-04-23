From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.0 -> 0.6.1
Date: Mon, 23 Apr 2018 08:23:00 +0000
Message-ID: <39359.c383494202@nixpkgs.nixlore.dev>
In-Reply-To: <39359@nixpkgs.nixlore.dev>
References: <39359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39359#issuecomment-383494202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39359&attempt_id=1bc6b78c-547d-4831-8f64-05b2f3b06c63)

Attempted: xonsh

Partial log (click to expand)
```
tests/test_xoreutils.py ......                                           [ 99%]
tests/aliases/test_source.py ..                                          [100%]

=============================== warnings summary ===============================
None
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
===== 3004 passed, 18 skipped, 4 deselected, 1 warnings in 178.28 seconds ======
/nix/store/qb49qz7fn29gy1yl2q580jhf4jqpcp5m-xonsh-0.6.1
```
