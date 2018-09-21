From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpi-client: 3.1.0 -> 4.1.0, fix tests
Date: Fri, 21 Sep 2018 18:26:20 +0000
Message-ID: <47142.c423630081@nixpkgs.nixlore.dev>
In-Reply-To: <47142@nixpkgs.nixlore.dev>
References: <47142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47142#issuecomment-423630081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47142&attempt_id=3353e716-7226-44f0-8df2-949cf70ab892)

Attempted: devpi-client

Partial log (click to expand)
```
SKIP [1] /nix/store/ml2s1hjf20j5h959saf114sd35bhrn0g-devpi-server-4.4.0/lib/python2.7/site-packages/test_devpi_server/functional.py:433: Mapp implementation doesn't have 'get_simple' method.
SKIP [1] testing/test_main.py:57: condition: sys.version_info < (3,)

=============================== warnings summary ===============================
<undetermined location>
  Module already imported so cannot be rewritten: _pytest.pytester

-- Docs: https://docs.pytest.org/en/latest/warnings.html
====== 188 passed, 3 skipped, 1 deselected, 1 warnings in 233.39 seconds =======
/nix/store/4z6qdr9jcc349zml9y3cyqs0zmnz45cg-devpi-client-4.1.0
```
