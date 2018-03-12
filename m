From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.shapely: fix darwin build
Date: Mon, 12 Mar 2018 07:18:30 +0000
Message-ID: <36837.c372213685@nixpkgs.nixlore.dev>
In-Reply-To: <36837@nixpkgs.nixlore.dev>
References: <36837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36837#issuecomment-372213685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36837&attempt_id=dab6a3c9-7652-4c27-b7aa-08eb1e652f44)

Attempted: pythonPackages.shapely

Partial log (click to expand)
```
tests/test_xy.py ..                                                      [100%]

=============================== warnings summary ===============================
tests/test_linestring.py:160
  assertion is always true, perhaps remove parentheses?

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================= 13 tests deselected ==============================
============ 251 passed, 13 deselected, 1 warnings in 6.32 seconds =============
/nix/store/zxf1nkamfsp1i3n186n5zn60sjfyj59z-python2.7-Shapely-1.6.4.post1
```
