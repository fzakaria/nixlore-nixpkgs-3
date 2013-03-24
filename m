From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mesa: use buildEnv to join mesa(noglu) and glu
Date: Sun, 24 Mar 2013 11:54:56 +0000
Message-ID: <405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had a brief discussion in https://github.com/NixOS/nixpkgs/commit/aa0fb7306430be2222aa89b88a060f80d7a023c0 and @peti suggested what I think was the best solution to the upstream split of mesa and glu.

From the (little) tests I did, it seems to work (for example, SDL GL apps do work again) and I found no more references of mesa_noglu in nixpkgs besides the wxGTK one that I already fixed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/405
base-commit: 3a157d2c6cf0696ab1138e8100105abb8d8b3f83
