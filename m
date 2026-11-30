From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] high-tide: 1.7.0 -> 1.19.0
Date: Mon, 30 Nov 2026 20:23:29 +0000
Message-ID: <595778.patch.aebdebdadc27@nixpkgs.nixlore.dev>
In-Reply-To: <595778@nixpkgs.nixlore.dev>
References: <595778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595778/commits/aebdebdadc27bcaf4fc71f3f368df0aa32f0484c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/high-tide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
index cf8fd3e526af..94114c1b3f78 100644
--- a/pkgs/by-name/hi/high-tide/package.nix
+++ b/pkgs/by-name/hi/high-tide/package.nix
@@ -20,14 +20,14 @@
 
 python313Packages.buildPythonApplication (finalAttrs: {
   pname = "high-tide";
-  version = "1.7.0";
+  version = "1.19.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Nokse22";
     repo = "high-tide";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DL0SNxaJefc4167ntX9C08A2bcPfTaN9Ioi1z1Nwf3M=";
+    hash = "sha256-/GFyJWf7YClQ/LvK86RLL/uQYiN3NtpbRCVo+HbPoG8=";
   };
 
   nativeBuildInputs = [
