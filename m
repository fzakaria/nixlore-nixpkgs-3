From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.6 -> 0.6.7
Date: Tue, 19 Jun 2018 01:11:15 +0000
Message-ID: <42192.c398242803@nixpkgs.nixlore.dev>
In-Reply-To: <42192@nixpkgs.nixlore.dev>
References: <42192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42192#issuecomment-398242803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42192&attempt_id=20692730-9a4e-4ffe-9e09-a906f881bf24)

Attempted: xonsh

Partial log (click to expand)
```
tests/test_xoreutils.py ......                                           [ 99%]
tests/aliases/test_source.py ..                                          [100%]

=============================== warnings summary ===============================
None
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
===== 3002 passed, 18 skipped, 4 deselected, 1 warnings in 177.48 seconds ======
/nix/store/qw9csi1srff9bmsi6vhvf7qv43nvs64k-xonsh-0.6.7
```
