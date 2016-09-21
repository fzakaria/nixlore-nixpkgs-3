From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Miscellaneous: Don't use mkEnableOption
Date: Wed, 21 Sep 2016 04:28:58 +0000
Message-ID: <18803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18803
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes usages of `mkEnableOption` (#18767).

This is a work in progress. There are about a hundred more usages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18803
base-commit: ab40702c9689ec692d16d2b45b5d71dc19b9fe54
