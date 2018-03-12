From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.shapely: fix darwin build
Date: Mon, 12 Mar 2018 07:18:10 +0000
Message-ID: <36837.c372213604@nixpkgs.nixlore.dev>
In-Reply-To: <36837@nixpkgs.nixlore.dev>
References: <36837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36837#issuecomment-372213604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36837&attempt_id=8a800c20-24e1-4a63-9fa3-fd4e974cb1b5)

Attempted: pythonPackages.shapely

Partial log (click to expand)
```
tests/test_xy.py ..                                                      [100%]

=============================== warnings summary ===============================
tests/test_linestring.py:160
  assertion is always true, perhaps remove parentheses?

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================= 13 tests deselected ==============================
============ 251 passed, 13 deselected, 1 warnings in 1.46 seconds =============
/nix/store/236gqlkrbia9a9k1ykijzcx0gcw62jvl-python2.7-Shapely-1.6.4.post1
```
