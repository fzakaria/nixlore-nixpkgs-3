From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keychain: 3.0.4 -> 3.0.11
Date: Tue, 29 Sep 2026 12:17:13 +0000
Message-ID: <568236.patch.d854d60ce4b5@nixpkgs.nixlore.dev>
In-Reply-To: <568236@nixpkgs.nixlore.dev>
References: <568236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568236/commits/d854d60ce4b5c07362989d77c98457892fe0fc5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keychain/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keychain/package.nix b/pkgs/by-name/ke/keychain/package.nix
index 1e31e7f9ba4e..d14281688ae2 100644
--- a/pkgs/by-name/ke/keychain/package.nix
+++ b/pkgs/by-name/ke/keychain/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "keychain";
-  version = "3.0.4";
+  version = "3.0.11";
 
   pyproject = true;
 
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "danielrobbins";
     repo = "keychain";
     tag = finalAttrs.version;
-    hash = "sha256-1cIrbMj+Y94PuDapZVk2buVolAKisaQghWdyPD5xCMQ=";
+    hash = "sha256-rAURZLlYAok899CL/hb6hq1Y43TTMjUXwBfeHzCvoEI=";
   };
 
   build-system = with python3Packages; [
