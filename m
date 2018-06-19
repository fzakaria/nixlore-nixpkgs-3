From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.6 -> 0.6.7
Date: Tue, 19 Jun 2018 01:09:34 +0000
Message-ID: <42192.c398242523@nixpkgs.nixlore.dev>
In-Reply-To: <42192@nixpkgs.nixlore.dev>
References: <42192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42192#issuecomment-398242523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42192&attempt_id=938653b0-b4b3-4825-a8eb-0b6d8e62b3e9)

Attempted: xonsh

Partial log (click to expand)
```

/nix/store/66xf369qpzkdn2fwwf7v6fmzq0763qsd-xonsh-0.6.7/lib/python3.6/site-packages/xonsh/platform.py:491: AttributeError
=============================== warnings summary ===============================
None
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
 17 failed, 2980 passed, 23 skipped, 4 deselected, 1 warnings in 66.25 seconds =
builder for '/nix/store/h9k7qj2hwpj7hx2cxk9wzh2fpv99g1bh-xonsh-0.6.7.drv' failed with exit code 1
error: build of '/nix/store/h9k7qj2hwpj7hx2cxk9wzh2fpv99g1bh-xonsh-0.6.7.drv' failed
```
