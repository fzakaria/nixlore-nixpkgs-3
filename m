From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvetui: 1.4.5 -> 1.4.6
Date: Tue, 15 Dec 2026 17:47:32 +0000
Message-ID: <602879.patch.0c8bacbeda78@nixpkgs.nixlore.dev>
In-Reply-To: <602879@nixpkgs.nixlore.dev>
References: <602879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602879/commits/0c8bacbeda7829889622902e3befaba485136652
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pvetui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pv/pvetui/package.nix b/pkgs/by-name/pv/pvetui/package.nix
index 3537e0ad6f33..94acf1ffae60 100644
--- a/pkgs/by-name/pv/pvetui/package.nix
+++ b/pkgs/by-name/pv/pvetui/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "pvetui";
-  version = "1.4.5";
+  version = "1.4.6";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule (finalAttrs: {
     owner = "devnullvoid";
     repo = "pvetui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A+1sDdO5Z/DqE1Vsvk4If4e6oOeHDV9HJqDO4Ko/aWc=";
+    hash = "sha256-FW1UDh9k+fmvECRkSDhcYdCuEe4cC1cBXqb2S2laVEw=";
   };
 
-  vendorHash = "sha256-+gsHBGvn75fXwzphLKcu4DSgYppaPQiEZVAVFA21teU=";
+  vendorHash = "sha256-ZnOmBBt8gDFh8Lg70GQz6VUT+MrdCHXY81wfccEP2Lk=";
 
   subPackages = [ "cmd/pvetui" ];
 
