From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.3 -> 0.6.4
Date: Sun, 20 May 2018 17:27:22 +0000
Message-ID: <40821.c390497834@nixpkgs.nixlore.dev>
In-Reply-To: <40821@nixpkgs.nixlore.dev>
References: <40821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40821#issuecomment-390497834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40821&attempt_id=d8049686-b9ba-4436-b685-33d3415360fc)

Attempted: xonsh

Partial log (click to expand)
```
tests/test_xoreutils.py ......                                           [ 99%]
tests/aliases/test_source.py ..                                          [100%]

=============================== warnings summary ===============================
None
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
===== 3001 passed, 18 skipped, 4 deselected, 1 warnings in 179.17 seconds ======
/nix/store/l4d65gwsdzyrx7spzch5p5bxpvzc5wsy-xonsh-0.6.4
```
