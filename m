From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-aidot: 0.3.59 -> 0.3.60
Date: Mon, 28 Dec 2026 07:56:46 +0000
Message-ID: <608380.patch.41a30d00bc2a@nixpkgs.nixlore.dev>
In-Reply-To: <608380@nixpkgs.nixlore.dev>
References: <608380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608380/commits/41a30d00bc2a257697ee86da70dad24ea5a2f66e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-aidot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-aidot/default.nix b/pkgs/development/python-modules/python-aidot/default.nix
index c116763a700a..bfbff9d23a4f 100644
--- a/pkgs/development/python-modules/python-aidot/default.nix
+++ b/pkgs/development/python-modules/python-aidot/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-aidot";
-  version = "0.3.59";
+  version = "0.3.60";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AiDot-Development-Team";
     repo = "python-AiDot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aikO6OzbA4Dfa71c72vChpIzZrqW6nAhkKURQA6JZ8U=";
+    hash = "sha256-UjamodshMTBwvPLtPC24yhhSzoAEAWvxIx/sTrMcdgc=";
   };
 
   build-system = [ setuptools ];
