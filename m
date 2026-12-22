From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-regex: 2026.12.8.20261209 -> 2026.12.19.20261222
Date: Tue, 22 Dec 2026 16:13:13 +0000
Message-ID: <606018.patch.e75a16f37a87@nixpkgs.nixlore.dev>
In-Reply-To: <606018@nixpkgs.nixlore.dev>
References: <606018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606018/commits/e75a16f37a87698f64e8ef9ead9b26adf7088389
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-regex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-regex/default.nix b/pkgs/development/python-modules/types-regex/default.nix
index 18c87710922a..88d18d0bf954 100644
--- a/pkgs/development/python-modules/types-regex/default.nix
+++ b/pkgs/development/python-modules/types-regex/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-regex";
-  version = "2026.12.8.20261209";
+  version = "2026.12.19.20261222";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_regex";
     inherit (finalAttrs) version;
-    hash = "sha256-vgrnUH3XVrLtXpmIQkPg5qcuWk+Zgrd7SZTcAqMdzlQ=";
+    hash = "sha256-4oBS8eyuziTm2V11/lnwPbD7A4R+SBczeQHc6HrNqyU=";
   };
 
   build-system = [ setuptools ];
