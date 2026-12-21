From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gg-jj: 0.46.0 -> 0.48.0
Date: Mon, 21 Dec 2026 18:17:11 +0000
Message-ID: <605633.patch.61342478879d@nixpkgs.nixlore.dev>
In-Reply-To: <605633@nixpkgs.nixlore.dev>
References: <605633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605633/commits/61342478879db3258275027c9e3a5192503b89bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/gg-jj/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
index de95f550653e..d85aadab032e 100644
--- a/pkgs/by-name/gg/gg-jj/package.nix
+++ b/pkgs/by-name/gg/gg-jj/package.nix
@@ -25,16 +25,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gg";
-  version = "0.46.0";
+  version = "0.48.0";
 
   src = fetchFromGitHub {
     owner = "gulbanana";
     repo = "gg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y03LJeC9SpNmu4FUX2el5C4irjXjoJ3h6cwY7y3mQWg=";
+    hash = "sha256-QubGDe1KJQ5sb46uZ/DW7U9sSMZnSYy2eJK7pAVK3V4=";
   };
 
-  cargoHash = "sha256-DzMvX8Lc/a11yFbLeX3gcxPzCERwqOOu1AIskrTNOcs=";
+  cargoHash = "sha256-clfXpjfwUeyfDnWb7bBsYOu4uA12hnDz3p7CYjMVADA=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs)
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       src
       patches
       ;
-    hash = "sha256-GSt8wQUFy7z/1jg8qxErJXWB27MVfR4oKMPtYc/lqVk=";
+    hash = "sha256-/PhyOhEmaXKkIP569jrONSf/lKDKdOKcSprIvsDTfLk=";
   };
 
   nativeBuildInputs = [
