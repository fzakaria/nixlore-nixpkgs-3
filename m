From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert systemd interface version to 2 [19.09 backport]
Date: Sun, 22 Sep 2019 21:29:30 +0000
Message-ID: <69267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69267
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backports https://github.com/NixOS/nixpkgs/pull/68906 to 19.09. It prevents users having to reboot when upgrading to 19.09.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69267
base-commit: 7a7a80bc463f5f1fdea8739fca937630f3486cc4
