From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.7 -> 0.6.8
Date: Tue, 03 Jul 2018 19:26:54 +0000
Message-ID: <42930.c402267461@nixpkgs.nixlore.dev>
In-Reply-To: <42930@nixpkgs.nixlore.dev>
References: <42930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42930#issuecomment-402267461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42930&attempt_id=c7837408-e4c2-439a-b5be-a0aff9cca40b)

Attempted: xonsh

Partial log (click to expand)
```
tests/test_xoreutils.py ......                                           [ 99%]
tests/aliases/test_source.py ..                                          [100%]

=============================== warnings summary ===============================
<undetermined location>
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
====== 3004 passed, 18 skipped, 4 deselected, 1 warnings in 66.92 seconds ======
/nix/store/yp41kipqmmsjl0ldi4b16z2590shv9dp-xonsh-0.6.8
```
