From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt54: fix setup-hook.sh, lib/ was not populated in some cases
Date: Wed, 01 Jul 2015 18:52:30 +0000
Message-ID: <8590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8590
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to fix #7897 I noticed that `qmake-calibre-2.28.0/lib` was empty, while the other directories were correctly populated. This patch fixes this problem. However I don't know much about the qt5 expression, so this change might break other things.

cc  @ttuegel @qknight

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8590
base-commit: 0cc53d07110ee4cb4600a66b345eb4db4cd3d2e6
