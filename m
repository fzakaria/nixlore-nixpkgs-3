From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uiprotect: 25.8.1 -> 25.9.12
Date: Sun, 27 Dec 2026 14:36:17 +0000
Message-ID: <608077.patch.a8e0f518999f@nixpkgs.nixlore.dev>
In-Reply-To: <608077@nixpkgs.nixlore.dev>
References: <608077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608077/commits/a8e0f518999f2a3af7ee08b30a76d085a5fa670e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uiprotect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index 52c1e811f1dc..94b6c309a94b 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uiprotect";
-  version = "25.8.1";
+  version = "25.9.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uilibs";
     repo = "uiprotect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aaAjHkUHXpS5Rg1d1BDnh3ZJ99jZuFks5brv8kMRf+k=";
+    hash = "sha256-VUeNxuq774nGP5MTT3j2x12zfrnYcalyHriV6z8dEd4=";
   };
 
   build-system = [ poetry-core ];
