From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "kdeFrameworks: 5.37 -> 5.38"
Date: Wed, 13 Sep 2017 16:58:32 +0000
Message-ID: <29321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29321
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#29277.

Upstream documented a [show-stopping bug](https://bugs.kde.org/show_bug.cgi?id=384597) and recommends we do not release based on Frameworks 5.38 yet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29321
base-commit: aff74b6af7140d743dfeeb5e98dd024daf09e531
