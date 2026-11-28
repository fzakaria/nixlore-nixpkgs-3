From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqldef: 3.11.30 -> 3.12.0
Date: Sat, 28 Nov 2026 23:35:29 +0000
Message-ID: <594786.patch.4da258d7adda@nixpkgs.nixlore.dev>
In-Reply-To: <594786@nixpkgs.nixlore.dev>
References: <594786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594786/commits/4da258d7adda71c79944cf4f4880902750e83ce4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqldef/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/sqldef/package.nix b/pkgs/by-name/sq/sqldef/package.nix
index f151e533d93b..3a0ef863cd60 100644
--- a/pkgs/by-name/sq/sqldef/package.nix
+++ b/pkgs/by-name/sq/sqldef/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "sqldef";
-  version = "3.11.30";
+  version = "3.12.0";
 
   src = fetchFromGitHub {
     owner = "sqldef";
     repo = "sqldef";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jTIo9lZgCCZhoGU+HofovXSKUPlrehvLnboa4abU/8s=";
+    hash = "sha256-LBxDxDs/uVg60GeSI3KUwKHDTp5I8bpzOjCsHtefwMk=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-fTUaUDFY/Y6x5yhWfvyZLL4WWnuIuxdQdAQ9KZ3RAZQ=";
+  vendorHash = "sha256-6nbmDtARBV4pHskCJO6VZ/TVTIFEuaxMHgmWcB6Gmw4=";
 
   ldflags = [
     "-s"
