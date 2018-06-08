From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.4 -> 0.6.6
Date: Fri, 08 Jun 2018 05:14:34 +0000
Message-ID: <41654.c395649564@nixpkgs.nixlore.dev>
In-Reply-To: <41654@nixpkgs.nixlore.dev>
References: <41654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41654#issuecomment-395649564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41654&attempt_id=03f81b5e-feb2-4a38-aa8f-a1c06c258163)

Attempted: xonsh

Partial log (click to expand)
```
tests/test_xoreutils.py ......                                           [ 99%]
tests/aliases/test_source.py ..                                          [100%]

=============================== warnings summary ===============================
None
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
===== 3002 passed, 18 skipped, 4 deselected, 1 warnings in 177.39 seconds ======
/nix/store/hipnrgj4k8wan2xkj0x7aqdw89jqicms-xonsh-0.6.6
```
