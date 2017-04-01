From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix acme dir permissions 17.03
Date: Sat, 01 Apr 2017 13:11:20 +0000
Message-ID: <24531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24531
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the permissions error of #24529 (but not the startup delay mentioned in https://github.com/NixOS/nixpkgs/issues/24529#issuecomment-290919091).

You probably want to cherry-pick that onto `master` too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24531
base-commit: 0a1483b83ab23a5ab1c4a2da4389682f872edc6f
