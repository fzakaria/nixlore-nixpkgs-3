From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] taskserver : use pythonPackage.buildPythonPackage
Date: Wed, 12 Oct 2016 16:10:24 +0000
Message-ID: <19490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19490
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The taskserver module used the top level attribute buildPythonPackage
which is now inexistant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19490
base-commit: ea1a8cf5f096bc6c3da917519ff34e403ef0712e
