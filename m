From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.1 -> 0.6.3
Date: Mon, 14 May 2018 02:58:26 +0000
Message-ID: <40469.c388683528@nixpkgs.nixlore.dev>
In-Reply-To: <40469@nixpkgs.nixlore.dev>
References: <40469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40469#issuecomment-388683528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40469&attempt_id=fd2edbc8-78cc-4c5f-814a-89ba4b739ab3)

Attempted: xonsh

Partial log (click to expand)
```
tests/test_xoreutils.py ......                                           [ 99%]
tests/aliases/test_source.py ..                                          [100%]

=============================== warnings summary ===============================
None
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
====== 3001 passed, 18 skipped, 4 deselected, 1 warnings in 39.30 seconds ======
/nix/store/prjh0vgnnn80ba9im4j9minjivsa8bj4-xonsh-0.6.3
```
