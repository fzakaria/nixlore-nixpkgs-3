From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lon: 1.0.0 -> 1.1.0
Date: Mon, 28 Dec 2026 15:49:38 +0000
Message-ID: <608547.patch.3bb3aeaaf87c@nixpkgs.nixlore.dev>
In-Reply-To: <608547@nixpkgs.nixlore.dev>
References: <608547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608547/commits/3bb3aeaaf87c69f9feab9eaa3a818c0fa22191ec
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nikstur/lon/blob/1.1.0/CHANGELOG.md
---
 pkgs/by-name/lo/lon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/lon/package.nix b/pkgs/by-name/lo/lon/package.nix
index 562b019f4b30..2c5e59838ca2 100644
--- a/pkgs/by-name/lo/lon/package.nix
+++ b/pkgs/by-name/lo/lon/package.nix
@@ -15,13 +15,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lon";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "nikstur";
     repo = "lon";
     tag = finalAttrs.version;
-    hash = "sha256-rNQ3RuTYu7gM/pmchuvb/xNeRo/m82M4iZq2g89r3UA=";
+    hash = "sha256-wiZ3RcuBYnmyFBhoh//aQw7/7O4sRAhg449F5gDvTQA=";
   };
 
   sourceRoot = "source/rust/lon";
