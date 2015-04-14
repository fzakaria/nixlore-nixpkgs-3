From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix buildPythonPackage overriding.
Date: Tue, 14 Apr 2015 16:56:27 +0000
Message-ID: <7381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7381
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makeOverridable takes a function and an argument, the parenthesis
caused there to be only one argument which works but cannot
be overridden.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7381
base-commit: 745b1ce04a09176ebcfcf81257b7f23c5ec55a23
