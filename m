From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python314Packages.rst2ansi: fix version date
Date: Thu, 21 May 2026 14:28:11 +0000
Message-ID: <522675.patch.4a86f7c79efe@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/4a86f7c79efe2214f2c47bab45e2165e38cd039e
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Snaipe/python-rst2ansi/commit/3728e16f8b8b1dc338e5df90ba2c4a93ee054b3f was made at 2026-01-07
---
 pkgs/development/python-modules/rst2ansi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rst2ansi/default.nix b/pkgs/development/python-modules/rst2ansi/default.nix
index f5e3fd63d1fb..8a31337348a8 100644
--- a/pkgs/development/python-modules/rst2ansi/default.nix
+++ b/pkgs/development/python-modules/rst2ansi/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage {
   pname = "rst2ansi";
-  version = "0.1.5-unstable-2025-02-12";
+  version = "0.1.5-unstable-2026-01-07";
   format = "setuptools";
 
   src = fetchFromGitHub {
