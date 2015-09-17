From: "dasjoe" <dasjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stage-1: fix ZFS root mount
Date: Thu, 17 Sep 2015 22:50:56 +0000
Message-ID: <9905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9905
X-GitHub-Login: dasjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #9904, although `stage-2-init.sh` still tries to remount `/` rw, then complains about not being able to do so.

Signed-off-by: Hajo Möller dasjoe@gmail.com

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9905
base-commit: ec765da36f1c05bfc765c8f07d9129502d270b4f
