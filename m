From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/81] gickup: 0.10.47 -> 0.10.48
Date: Sat, 26 Dec 2026 17:02:36 +0000
Message-ID: <607698.patch.6a223649dee2@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/6a223649dee21e744e1beb4d2488d9792a51b41e
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gickup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gickup/package.nix b/pkgs/by-name/gi/gickup/package.nix
index 99cf2a9cbf94..95a2a20bcca1 100644
--- a/pkgs/by-name/gi/gickup/package.nix
+++ b/pkgs/by-name/gi/gickup/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gickup";
-  version = "0.10.47";
+  version = "0.10.48";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cooperspencer";
     repo = "gickup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wa5G7As/eoRytyojsUSciKkVtJ3SoamyZy5t1vd/WBE=";
+    hash = "sha256-xIr9rRleFBcd++2AW64hmkJ+pIEKP6OBzs1EpLB6uVg=";
   };
 
-  vendorHash = "sha256-MF5nvbtJBJSZ7y1o3dH2F8dcdNJP+cogV1q5b0o9NcM=";
+  vendorHash = "sha256-kgXHjW1wDaueMSo3KnCn45sHp+BbVjyjmeBzoFZLTbI=";
 
   ldflags = [ "-X main.version=${finalAttrs.version}" ];
 
