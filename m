From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datalad: 1.8.0 -> 1.8.1
Date: Sat, 26 Dec 2026 13:10:12 +0000
Message-ID: <607632.patch.39651a37ab1f@nixpkgs.nixlore.dev>
In-Reply-To: <607632@nixpkgs.nixlore.dev>
References: <607632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607632/commits/39651a37ab1fe99201dc27d10fb12da7e5a1bf51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index 961f5322843c..35714310962c 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -48,14 +48,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datalad";
-  version = "1.8.0";
+  version = "1.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "datalad";
     repo = "datalad";
     tag = finalAttrs.version;
-    hash = "sha256-oQV+6bc8FVbd2HlOKErf4eoCnDZc8KFqWB3AqHdXkQU=";
+    hash = "sha256-+iw9zRL8eyOGwlyHed8hyDkSJ91/DQZ2zwQ8Yj80sWM=";
   };
 
   # Hash variance between Darwin and Linux
