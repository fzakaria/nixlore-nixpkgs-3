From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_nixos/redis:_[19.09]_Disable_hugepages_for_redis_vi?= =?utf-8?q?a_sysctl_and_not_via_a_sys=E2=80=A6?=
Date: Mon, 21 Oct 2019 20:46:59 +0000
Message-ID: <71585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71585
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…temd-oneshot

This is the backport of #71584.
Fixes #71414
cc @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71585
base-commit: ec20b31cff78642db17bf9455dd1366c7ba551bc
