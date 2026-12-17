From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swh-storage: 4.3.0 -> 4.4.0
Date: Thu, 17 Dec 2026 03:00:28 +0000
Message-ID: <603491.patch.f65a4a9ba4a9@nixpkgs.nixlore.dev>
In-Reply-To: <603491@nixpkgs.nixlore.dev>
References: <603491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603491/commits/f65a4a9ba4a990202f4300c0a438a609fb582f72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-storage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-storage/default.nix b/pkgs/development/python-modules/swh-storage/default.nix
index ec07ce2496f8..e637c2846ee1 100644
--- a/pkgs/development/python-modules/swh-storage/default.nix
+++ b/pkgs/development/python-modules/swh-storage/default.nix
@@ -40,7 +40,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-storage";
-  version = "4.3.0";
+  version = "4.4.0";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -49,7 +49,7 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-storage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e2KoL5vr7WSsc48hghSRb7a/ngL4H+X0TZpQ/wELv9s=";
+    hash = "sha256-PPi9IYfEyCMC2sArs2aq+WaEGtsFu6zyFyOi8PdSZ3A=";
   };
 
   build-system = [
