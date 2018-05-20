From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.3 -> 0.6.4
Date: Sun, 20 May 2018 17:24:45 +0000
Message-ID: <40821.c390497668@nixpkgs.nixlore.dev>
In-Reply-To: <40821@nixpkgs.nixlore.dev>
References: <40821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40821#issuecomment-390497668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40821&attempt_id=e7763232-81b5-4ad8-999f-92fd6530f739)

Attempted: xonsh

Partial log (click to expand)
```
tests/test_xoreutils.py ......                                           [ 99%]
tests/aliases/test_source.py ..                                          [100%]

=============================== warnings summary ===============================
None
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
====== 3001 passed, 18 skipped, 4 deselected, 1 warnings in 40.49 seconds ======
/nix/store/zdkhffpw9yfjkxi877mildima9kp7skm-xonsh-0.6.4
```
