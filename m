From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bzip2: Fix cross-compilation
Date: Thu, 11 Feb 2016 12:59:50 +0000
Message-ID: <12934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12934
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cross-compiling the "patchPhase" from the parent attribute set was
preventing application of patches specified in the crossDrv. Fix by
turning patchPhase into postPatch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12934
base-commit: ccece1ca88cac4f665cb956164de48eadd2c3907
