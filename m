From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Introduce patchShebangsPhase in preConfigurePhases
Date: Fri, 02 Jan 2015 02:01:51 +0000
Message-ID: <5525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5525
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #5368, PR is against the staging branch (stdenv change).

I took the liberty to remove current redundant use of "patchShebangs" function in nixpkgs tree.

cc @edolstra @rbvermaa @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5525
base-commit: d8c5d95330d9806b3ee30569de76660f3931d5ee
