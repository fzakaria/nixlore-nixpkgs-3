From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildPythonApplication: function for building Python applications
Date: Fri, 19 Feb 2016 09:33:45 +0000
Message-ID: <13118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13118
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the only difference is that namePrefix is not set.

All Python applications, which should be everything outside of `python-packages.nix`, should use this function instead of `buildPythonPackage`.

Closes #1468

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13118
base-commit: cc58339345399d6831fb2e44801e5aca33e4323a
