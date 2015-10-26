From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ncurses: revived clang patch
Date: Mon, 26 Oct 2015 12:11:04 +0000
Message-ID: <10622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10622
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch was introduced by 3e8344d334d42824ac3061a919ac15b19a1bf21d (#3661, Aug 17), then deleted by 0a32eab91e7a547325958da2581933a98095d50c (staging branch, Oct 5). I cannot bootstrap from staging branch on Darwin without this patch. I have no idea why the patch was deleted.

See also #2986.

Tested on OS X 10.11, staging branch with #10621 applied.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10622
base-commit: 1d640f029f3c9de3d049f0c0a9b7280592fce5db
