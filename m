From: "Superredstone" <patrickcanal3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rufin: 0.22.0 -> 0.23.0
Date: Sun, 20 Dec 2026 20:48:58 +0000
Message-ID: <605205.patch.0bca25cafcce@nixpkgs.nixlore.dev>
In-Reply-To: <605205@nixpkgs.nixlore.dev>
References: <605205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605205/commits/0bca25cafcce6c5dbc62d7c8ddd0cef409798670
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
index 70e8ec29f7c6..bebeec3012b7 100644
--- a/pkgs/by-name/ru/rufin/package.nix
+++ b/pkgs/by-name/ru/rufin/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rufin";
-  version = "0.22.0";
+  version = "0.23.0";
 
   __structuredAttrs = true;
 
@@ -33,12 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rufin-app";
     repo = "rufin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S/sPoDTqBk3/gjciLC4zOuhtgNlSSG0ht76DoAwyHt0=";
+    hash = "sha256-XjSBPQIuCeOIj6ReW0cu3OUrs/t++9wB82ZbgKAtn94=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-kJF8IzxyPRDmDocH+D19gWSERcCErXijQSaKq9vIrkw=";
+    hash = "sha256-7GucI0ykeEpYeXsHaPgi+gbnsnDDxAevfV6cTo5qDbY=";
   };
 
   strictDeps = true;
