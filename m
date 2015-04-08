From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Haskell: fix llvm-general
Date: Wed, 08 Apr 2015 09:36:31 +0000
Message-ID: <7259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7259
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes `llvm-general` and `llvm-general-pure` packages. Regeneration from Hackage needed for new versions with https://github.com/bscarlet/llvm-general/issues/139 fixed. @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7259
base-commit: bee0ccd1f53ca69a6f433c0b49927c7e86041179
