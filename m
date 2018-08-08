From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lsyncd: 2.2.2 -> 2.2.3
Date: Wed, 08 Aug 2018 21:40:09 +0000
Message-ID: <44770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44770
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lsyncd has been updated to 2.2.3 since last March. It introduced a problem with CMake not being able to find lua.
That was fixed in this PR https://github.com/axkibe/lsyncd/pull/500, which has been merged, but not yet released to a stable version.
That's why a patch was introduced in this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44770
base-commit: 2fdb6dc18c14eb235d4b09a79bdfc866f47b26a6
