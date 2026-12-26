From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/81] castsponsorskip: 0.8.3 -> 0.9.0
Date: Sat, 26 Dec 2026 17:02:32 +0000
Message-ID: <607698.patch.24a4dc74846e@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/24a4dc74846ed2b1fc68bfeaf02721680686e679
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/castsponsorskip/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/castsponsorskip/package.nix b/pkgs/by-name/ca/castsponsorskip/package.nix
index 457c3f36e7d4..a5e885f055fc 100644
--- a/pkgs/by-name/ca/castsponsorskip/package.nix
+++ b/pkgs/by-name/ca/castsponsorskip/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "castsponsorskip";
-  version = "0.8.3";
+  version = "0.9.0";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ buildGoModule (finalAttrs: {
     owner = "gabe565";
     repo = "CastSponsorSkip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qPn753aSKlMdSEEN1QYuS3hDYtjL4Pm07mEKY1kI5Ak=";
+    hash = "sha256-0HhRDqYc+9mNDlIWHWX+WgDvUFag0fUyXgPoNJaNztE=";
   };
 
-  vendorHash = "sha256-ph6rwr4FxuNpFF5DedsrMEnm28xR11bC7EcaNQJcyug=";
+  vendorHash = "sha256-ujrs1DNrM5pdgSy+J9kGZhYF4PWgQE/B+rLmLE3PEDQ=";
 
   checkFlags =
     let
