From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Python: don't propagate blas"
Date: Mon, 25 Apr 2016 16:16:09 +0000
Message-ID: <14978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14978
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#14975

This is incorrect. I thought we statically compiled but we don't.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14978
base-commit: a8f1a965402469476e849d86cca1badaa3eb1f9f
