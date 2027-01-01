From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncyomi: 1.9.1 -> 1.9.2
Date: Fri, 01 Jan 2027 22:19:17 +0000
Message-ID: <610320.patch.d65884681fce@nixpkgs.nixlore.dev>
In-Reply-To: <610320@nixpkgs.nixlore.dev>
References: <610320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610320/commits/d65884681fce6a4257e9d8417431fc7268e57478
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncyomi/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
index cfe387607a53..b1069c24fbcc 100644
--- a/pkgs/by-name/sy/syncyomi/package.nix
+++ b/pkgs/by-name/sy/syncyomi/package.nix
@@ -14,16 +14,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "syncyomi";
-  version = "1.9.1";
+  version = "1.9.2";
 
   src = fetchFromGitHub {
     owner = "syncyomi";
     repo = "syncyomi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O0C420esuCqA9cLIEOtD/5YMIi34eWTTVtyfB7HxRxE=";
+    hash = "sha256-I3rLJ9u0IAy1H8VzHtVwCit/FkluJa2kR3DkZB/62ys=";
   };
 
-  vendorHash = "sha256-fk7/fx4C2WC2QQtOxtEs6o7E9z1ADshY9fB8rwG2DR8=";
+  vendorHash = "sha256-jvtatr8EYJF0iiR52jrfj/0BqcDiIxB+vUuAG6+gMlw=";
 
   excludedPackages = [
     "./e2e"
@@ -69,7 +69,7 @@ buildGoModule (finalAttrs: {
           ;
         pnpm = pnpm_11;
         fetcherVersion = 5;
-        hash = "sha256-872qV5y3kz9RQo3xKkYLnryNNZ3T2Mrw44YuXnI1GIw=";
+        hash = "sha256-lVpNvqKcm4sYMDj7c8wROrIrhY9nu/kpgNjb2z8Ag9A=";
       };
 
       nativeBuildInputs = [
