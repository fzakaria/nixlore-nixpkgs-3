From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Revert "Merge branch 'modprobe-fix' of git://github.com/abbradar/nixpkgs""
Date: Wed, 24 Aug 2016 11:38:08 +0000
Message-ID: <17957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17957
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert a revert of a merge that shouldn't have been in master but was intentionally in staging.

Next time I'll do this right after the revert instead of so far down the line...

This reverts commit 9adad8612b082bcbae30c81678a04b79a44079a4.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17957
base-commit: 78b7529ee36603182ae34354d7cbc3dcfc228317
