From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] redshift: 1.9.1 -> 1.10
Date: Fri, 03 Jul 2015 01:24:47 +0000
Message-ID: <8611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8611
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes:
- The current linking to `geoclue2` looks nice but doesn't actually _do_
  anything. Only clients whitelisted by the geoclue package are
  allowed. Use static locations for now, like the NixOS service does.
- `redshift-gtk` still needs some work (icon). It at least runs now,
  but can't control non-user instances like the NixOS service uses.
  This isn't a bug, but will confuse people.
- Add myself as a maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8611
base-commit: c5245300e214188cf072594f8f3fe64d69da07ba
