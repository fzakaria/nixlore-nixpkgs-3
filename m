From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devpi-server: 4.3.1 -> 4.4.0
Date: Thu, 15 Feb 2018 08:06:34 +0000
Message-ID: <34983.c365852336@nixpkgs.nixlore.dev>
In-Reply-To: <34983@nixpkgs.nixlore.dev>
References: <34983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34983#issuecomment-365852336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34983&attempt_id=593d0345-4b8a-4eae-a9cf-4e0fd4096917)

Partial log (click to expand)
```
2018-02-15 07:55:48,042 DEBUG [NOTI] waiting for tx-serial 178
=============================== warnings summary ===============================
None
  Module already imported so cannot be rewritten: _pytest.pytester

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 1 tests deselected ==============================
= 1 failed, 181 passed, 2 skipped, 1 deselected, 1 warnings in 720.87 seconds ==
builder for '/nix/store/a0xmnc9chy5pimvkk2j5m6pmg48kc3zz-devpi-client-3.1.0.drv' failed with exit code 1
error: build of '/nix/store/a0xmnc9chy5pimvkk2j5m6pmg48kc3zz-devpi-client-3.1.0.drv' failed
```
