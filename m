From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.3 -> 0.6.4
Date: Sun, 20 May 2018 17:25:04 +0000
Message-ID: <40821.c390497690@nixpkgs.nixlore.dev>
In-Reply-To: <40821@nixpkgs.nixlore.dev>
References: <40821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40821#issuecomment-390497690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40821&attempt_id=b49e5394-9ed4-40bf-81c8-7c39a6554060)

Attempted: xonsh

Partial log (click to expand)
```

/nix/store/qf0hyfpm6jw94j31czcj1azlkzpc1s7n-xonsh-0.6.4/lib/python3.6/site-packages/xonsh/platform.py:491: AttributeError
=============================== warnings summary ===============================
None
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
 17 failed, 2979 passed, 23 skipped, 4 deselected, 1 warnings in 62.49 seconds =
builder for '/nix/store/1vbsjwvlmclqm1nvrr00nf7wfc3di5z1-xonsh-0.6.4.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/1vbsjwvlmclqm1nvrr00nf7wfc3di5z1-xonsh-0.6.4.drv' failed
```
