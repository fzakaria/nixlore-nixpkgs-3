From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Python: build 2.7 and 3.6 packages on Hydra again
Date: Sun, 13 Aug 2017 19:35:33 +0000
Message-ID: <28244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28244
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builds were disabled in https://github.com/NixOS/nixpkgs/commit/ccd1029f58a3bb9eca32d81bf3f33cb4be25cc66 because of evaluations that timed out. Since then SSD's are used and the amount of evaluations has dropped considerably since we stopped building all of i686.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28244
base-commit: a0aae85012ec4807d46495f44246ea092db2570e
