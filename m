From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devpi-server: 4.3.1 -> 4.4.0
Date: Thu, 15 Feb 2018 21:21:07 +0000
Message-ID: <34983.c366065521@nixpkgs.nixlore.dev>
In-Reply-To: <34983@nixpkgs.nixlore.dev>
References: <34983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34983#issuecomment-366065521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34983&attempt_id=18768e47-1f28-45d9-9de1-0b78b65484ff)

Partial log (click to expand)
```
SKIP [1] testing/test_main.py:57: condition: sys.version_info < (3,)

=============================== warnings summary ===============================
None
  Module already imported so cannot be rewritten: _pytest.pytester

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 2 tests deselected ==============================
====== 181 passed, 2 skipped, 2 deselected, 1 warnings in 718.71 seconds =======
/nix/store/2bsc9kdvzhymaw3ii2vg4aiz70qcqbd8-devpi-client-3.1.0
```
