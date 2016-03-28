From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacsPackagesNg: remove compatibility cl-lib
Date: Mon, 28 Mar 2016 11:32:39 +0000
Message-ID: <14264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14264
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ELPA has the compatibility library cl-lib-0.5 which interferes with the
builtin cl-lib-1.0.

(cherry picked from commit 6c05554b8560c9992afb5996c7d0e1a1f590f50c)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14264
base-commit: f12e91f2c59a51a2c8f9e9a872d793f3fa1b2784
