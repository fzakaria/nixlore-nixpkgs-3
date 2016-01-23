From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] WIP: Python: update pip to version 8.0.2
Date: Sat, 23 Jan 2016 13:28:37 +0000
Message-ID: <12570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12570
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates pip to the latest version.

At the time of writing this breaks many PyPy packages and so this PR should not be merged. See upstream issue: https://github.com/pypa/pip/issues/3414

These commits were originally part of #12552.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12570
base-commit: f18317885a51ec613d05762c04a7e5cd745d5768
