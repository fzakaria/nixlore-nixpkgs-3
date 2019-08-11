From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation bug or incomplete check for python shellHook development mode
Date: Sun, 11 Aug 2019 02:14:27 +0000
Message-ID: <66460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66460
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#L392 states `If we create a shell.nix file which calls buildPythonPackage, and if src is a local source, and if the local source has a setup.py, then development mode is activated.`
but it is not actually checked whether `src` is a local path.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66460
