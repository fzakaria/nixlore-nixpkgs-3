From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Lens cleanup
Date: Sun, 24 Aug 2014 10:56:46 +0000
Message-ID: <3755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3755
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes all of the breakages on Hydra introduced by the recent Lens v4.4 update. The only breakage not fixed is hcltest because it fails because of MonadRandom, which is unrelated to lens.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3755
base-commit: fd3ce991ef23319ebeddaf5419c184c44b422316
