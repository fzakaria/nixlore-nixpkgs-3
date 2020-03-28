From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] pythonPackages.effect: fix build by marking py3 only
Date: Sat, 28 Mar 2020 03:16:30 +0000
Message-ID: <83574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83574
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of https://github.com/NixOS/nixpkgs/pull/83573

Upstream only supports python >= 3.6:
https://github.com/python-effect/effect/#effect

CC @NixOS/nixos-release-managers

ZHF: #80379

(cherry picked from commit 3b7b98ce1e653db0123b7529a5a78961fa424fb3)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83574
base-commit: 35fe837b62596114b54f324f959e368e2879762d
