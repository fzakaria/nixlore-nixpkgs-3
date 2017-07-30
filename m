From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Python wrapper: undo change package accumulators
Date: Sun, 30 Jul 2017 06:43:58 +0000
Message-ID: <27761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27761
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because we would otherwise end up with broken wrappers because PATH and
PTYHONPATH weren't set.

Partially reverts 8d76effc178747f0c8f456fe619c1b014736a6af.

cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27761
base-commit: 20b8e4b4cfc8881fd00c400e7def97e71b800010
