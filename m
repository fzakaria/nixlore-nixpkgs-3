From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devpi-server: 4.3.1 -> 4.4.0
Date: Thu, 15 Feb 2018 07:47:24 +0000
Message-ID: <34983.c365848659@nixpkgs.nixlore.dev>
In-Reply-To: <34983@nixpkgs.nixlore.dev>
References: <34983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34983#issuecomment-365848659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34983&attempt_id=32fbdb41-41b1-48fd-80c9-9f21a999f51a)

Partial log (click to expand)
```
2018-02-15 07:45:31,372 DEBUG [NOTI] waiting for tx-serial 178
=============================== warnings summary ===============================
None
  Module already imported so cannot be rewritten: _pytest.pytester

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 1 tests deselected ==============================
= 1 failed, 181 passed, 2 skipped, 1 deselected, 1 warnings in 161.66 seconds ==
builder for '/nix/store/11lz20k93fck18k1vlpyixh2cjjfcsm2-devpi-client-3.1.0.drv' failed with exit code 1
error: build of '/nix/store/11lz20k93fck18k1vlpyixh2cjjfcsm2-devpi-client-3.1.0.drv' failed
```
