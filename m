From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devpi-server: 4.3.1 -> 4.4.0
Date: Thu, 15 Feb 2018 21:15:24 +0000
Message-ID: <34983.c366063922@nixpkgs.nixlore.dev>
In-Reply-To: <34983@nixpkgs.nixlore.dev>
References: <34983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34983#issuecomment-366063922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34983&attempt_id=c741f17c-7573-4540-b8a0-f25935aff277)

Partial log (click to expand)
```
SKIP [1] testing/test_main.py:57: condition: sys.version_info < (3,)

=============================== warnings summary ===============================
None
  Module already imported so cannot be rewritten: _pytest.pytester

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 2 tests deselected ==============================
====== 181 passed, 2 skipped, 2 deselected, 1 warnings in 166.75 seconds =======
/nix/store/hygdlwscc1adbfghr430dckkqrf5l2ys-devpi-client-3.1.0
```
