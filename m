From: "Daniel Vianna" <dmlvianna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] Update pkgs/development/python-modules/pytest-testmon/default.nix
Date: Wed, 12 Jun 2019 02:04:53 +0000
Message-ID: <63007.patch.cb459a9da7a9@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007/commits/cb459a9da7a9430669372e2a94a304ba02d31031
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: worldofpeace <worldofpeace@protonmail.ch>
---
 pkgs/development/python-modules/pytest-testmon/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
index 3e1909af3bf3..dda3f8cc314c 100644
--- a/pkgs/development/python-modules/pytest-testmon/default.nix
+++ b/pkgs/development/python-modules/pytest-testmon/default.nix
@@ -1,6 +1,5 @@
 { pkgs
 , lib
-, pythonPackages
 , buildPythonPackage
 , fetchPypi
 , coverage
