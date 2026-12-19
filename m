From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioslimproto: 3.6.12 -> 3.7.0
Date: Sat, 19 Dec 2026 10:56:08 +0000
Message-ID: <604605.patch.08936985b5d2@nixpkgs.nixlore.dev>
In-Reply-To: <604605@nixpkgs.nixlore.dev>
References: <604605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604605/commits/08936985b5d26b1bcef0b6c3698f21a89b4a2e43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioslimproto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioslimproto/default.nix b/pkgs/development/python-modules/aioslimproto/default.nix
index 706944a2c09d..553a9f82aa26 100644
--- a/pkgs/development/python-modules/aioslimproto/default.nix
+++ b/pkgs/development/python-modules/aioslimproto/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioslimproto";
-  version = "3.6.12";
+  version = "3.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "aioslimproto";
     tag = finalAttrs.version;
-    hash = "sha256-y7On/Qyunmey3S4v2FsuBD6rmTMapd7D+aTBgtkRXjM=";
+    hash = "sha256-YBUuIEJA8SqBQAQTCmlrfthuUCWqMORBaBjK1ttKmeE=";
   };
 
   nativeBuildInputs = [
