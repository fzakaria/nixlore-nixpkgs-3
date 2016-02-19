From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildPythonApplication: use new function for Python applications
Date: Fri, 19 Feb 2016 12:14:47 +0000
Message-ID: <13124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13124
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 49c68939db5ae9634f1400cfc7c78253939ff6df buildPythonApplication was introduced.
This commit converts (almost) all occurrences of buildPythonPackage with buildPythonApplication except those in
- pkgs/top-level/python-packages.nix
- pkgs/development/python-modules/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13124
base-commit: 7dc93ebdfffb8c2bc6388cb0d581827b0606a66e
