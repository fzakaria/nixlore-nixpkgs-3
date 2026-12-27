From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpunit: 13.5.4 -> 13.5.6
Date: Sun, 27 Dec 2026 13:55:44 +0000
Message-ID: <608059.patch.a1c5e282dccc@nixpkgs.nixlore.dev>
In-Reply-To: <608059@nixpkgs.nixlore.dev>
References: <608059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608059/commits/a1c5e282dccc93aae518d6f435133e15c7410585
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpunit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phpunit/package.nix b/pkgs/by-name/ph/phpunit/package.nix
index 67d1d730a986..55de6a0a5a05 100644
--- a/pkgs/by-name/ph/phpunit/package.nix
+++ b/pkgs/by-name/ph/phpunit/package.nix
@@ -8,16 +8,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "phpunit";
-  version = "13.5.4";
+  version = "13.5.6";
 
   src = fetchFromGitHub {
     owner = "sebastianbergmann";
     repo = "phpunit";
     tag = finalAttrs.version;
-    hash = "sha256-IVAhCY6FRicFWMGPpGQvwihe8pjSa8lLBnKAb9muqmQ=";
+    hash = "sha256-yGp6k67y7+08cc8RauySg+AeYlEAPVvR2Eq/2llcoYY=";
   };
 
-  vendorHash = "sha256-d5El6hojIQiz7Gs5c+JbLrbqNH4CoBsSSUIbvIMRzrk=";
+  vendorHash = "sha256-MfZwuG+IaSTjt5OqIEN1lX9CnJodNMBEsXkIJ0Tf4Y4=";
 
   passthru = {
     updateScript = nix-update-script { };
