From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.4 -> 0.6.6
Date: Fri, 08 Jun 2018 05:12:10 +0000
Message-ID: <41654.c395649199@nixpkgs.nixlore.dev>
In-Reply-To: <41654@nixpkgs.nixlore.dev>
References: <41654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41654#issuecomment-395649199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41654&attempt_id=489e77bc-598b-4264-b7dd-6f20048d427e)

Attempted: xonsh

Partial log (click to expand)
```

/nix/store/042mr0kllnsmy630wbk3c0y0pq0lwzjq-xonsh-0.6.6/lib/python3.6/site-packages/xonsh/platform.py:491: AttributeError
=============================== warnings summary ===============================
None
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
 11 failed, 2986 passed, 23 skipped, 4 deselected, 1 warnings in 31.26 seconds =
builder for '/nix/store/93k5hvgnnn4af4y4djqcda84mlagm6vy-xonsh-0.6.6.drv' failed with exit code 1
error: build of '/nix/store/93k5hvgnnn4af4y4djqcda84mlagm6vy-xonsh-0.6.6.drv' failed
```
