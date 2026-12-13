From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdpgw: 3.0.0 -> 3.2.1
Date: Sun, 13 Dec 2026 13:16:01 +0000
Message-ID: <601847.patch.cebf70e77bbe@nixpkgs.nixlore.dev>
In-Reply-To: <601847@nixpkgs.nixlore.dev>
References: <601847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601847/commits/cebf70e77bbe8c7e3ab381348ed20803d7b343c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rd/rdpgw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rd/rdpgw/package.nix b/pkgs/by-name/rd/rdpgw/package.nix
index 9bcb4fe58378..6e73558c28d2 100644
--- a/pkgs/by-name/rd/rdpgw/package.nix
+++ b/pkgs/by-name/rd/rdpgw/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "rdpgw";
-  version = "3.0.0";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "bolkedebruin";
     repo = "rdpgw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-shOv/fJrFGQspK2kyO5yX483trnSjwMjsd0UE6glYAI=";
+    hash = "sha256-iFm289amiEXOUdsZUWoXeUzqJ/tKItLNDYPBprtI/MI=";
   };
 
-  vendorHash = "sha256-i2CsuC0X9qoQCwNyvKhiVbbRQ2GCJwpDfVfN7HI4U0A=";
+  vendorHash = "sha256-VxAdNtLNB0YE2fgFgTwiiv1JEXv6WBLrAAG0Olq31yI=";
 
   nativeBuildInputs = [ pkg-config ];
 
