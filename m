From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osv-scanner: 2.7.0 -> 2.8.1
Date: Sat, 21 Nov 2026 05:59:50 +0000
Message-ID: <591178.patch.de6ab83d097b@nixpkgs.nixlore.dev>
In-Reply-To: <591178@nixpkgs.nixlore.dev>
References: <591178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591178/commits/de6ab83d097b2b518a6ffc10129fd37ba1adca52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osv-scanner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/os/osv-scanner/package.nix b/pkgs/by-name/os/osv-scanner/package.nix
index 530b07002c9b..c1e646b17f21 100644
--- a/pkgs/by-name/os/osv-scanner/package.nix
+++ b/pkgs/by-name/os/osv-scanner/package.nix
@@ -9,16 +9,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "osv-scanner";
-  version = "2.7.0";
+  version = "2.8.1";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "osv-scanner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QiViquOBkOl+UnsYZQK8dtE0I2kiOUXT8mfy6/4cFbc=";
+    hash = "sha256-Rm3ufuQx7u9kbXDuw0CYLGmpauGqyLtDhwvLnPAfTFE=";
   };
 
-  vendorHash = "sha256-0IV+50vJv81yUkDHeVOFLjma1Wzg0T7wdbA1ZSKXWgg=";
+  vendorHash = "sha256-p0FY0uVFjLs77na3xBDxGM4J7lND/FLw6dc3DLfFLzA=";
 
   subPackages = [
     "cmd/osv-scanner"
