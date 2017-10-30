From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "fetchzip and friends: Set "name" to "source" by default"
Date: Mon, 30 Oct 2017 21:12:13 +0000
Message-ID: <31004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31004
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/c3255fe8ec326d2c8fe9462d49ed83aa64d3e68f#commitcomment-25286020

This change invalidated all fetch* hashes, and nothing in staging could be built.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31004
base-commit: 5d41dda02db3f538fb253056575c151192d4ce41
