From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyspotify: 0.6.1 -> 0.7.0
Date: Wed, 23 Dec 2026 12:56:54 +0000
Message-ID: <606401.patch.520ef8d8562f@nixpkgs.nixlore.dev>
In-Reply-To: <606401@nixpkgs.nixlore.dev>
References: <606401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606401/commits/520ef8d8562ffce4b420a9f79c295c11b9cebfe5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyspotify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lazyspotify/package.nix b/pkgs/by-name/la/lazyspotify/package.nix
index 60f59f6351ce..a63782985ff7 100644
--- a/pkgs/by-name/la/lazyspotify/package.nix
+++ b/pkgs/by-name/la/lazyspotify/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lazyspotify";
-  version = "0.6.1";
+  version = "0.7.0";
 
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ buildGoModule (finalAttrs: {
     owner = "dubeyKartikay";
     repo = "lazyspotify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HLmaWIRYBJ5ErugKbg7ndW7Pf5Dozh6K1J2lSP8rTvE=";
+    hash = "sha256-4sREW7WXcnX8zH5bcqkEypAnfzlgvTsOyKH3ZbKw7Z0=";
   };
 
   vendorHash = "sha256-Axdt3/3ZOZY9Z5VUI6Wh77oIREOO26ODMyEgtscTmn8=";
