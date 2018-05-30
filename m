From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.16.4 (for release-18.03)
Date: Wed, 30 May 2018 04:30:55 +0000
Message-ID: <41244.c393027033@nixpkgs.nixlore.dev>
In-Reply-To: <41244@nixpkgs.nixlore.dev>
References: <41244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41244#issuecomment-393027033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41244&attempt_id=01819219-9f17-4d6b-9a52-893bf628a1ba)

Attempted: git

Partial log (click to expand)
```
Hunk #3 succeeded at 255 (offset 34 lines).
applying patch /nix/store/39s7y2l1las6jpw36a1z257xzrwy1mj5-symlinks-in-bin.patch
patching file Makefile
Hunk #1 succeeded at 2590 (offset 271 lines).
applying patch /nix/store/qgb13c66qn0dp18rsnvy9ygbqassb0rk-git-sh-i18n.patch
patching file git-sh-i18n.sh
Hunk #1 FAILED at 15.
1 out of 1 hunk FAILED -- saving rejects to file git-sh-i18n.sh.rej
builder for '/nix/store/bx862ckhp96mmd4a4d7c70k2ry02jy6h-git-2.16.4.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/bx862ckhp96mmd4a4d7c70k2ry02jy6h-git-2.16.4.drv' failed
```
