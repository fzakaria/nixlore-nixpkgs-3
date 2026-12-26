From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/57] phpunit: 13.4.6 -> 13.5.4
Date: Sat, 26 Dec 2026 21:42:20 +0000
Message-ID: <607782.patch.ca62dc87a474@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/ca62dc87a4745cff78f8e40d31658d2c15ab45fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2842136dd5c70e82bbc8257aa26f5f77ccaf95be)
---
 pkgs/by-name/ph/phpunit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phpunit/package.nix b/pkgs/by-name/ph/phpunit/package.nix
index ae0469c5c9fa..67d1d730a986 100644
--- a/pkgs/by-name/ph/phpunit/package.nix
+++ b/pkgs/by-name/ph/phpunit/package.nix
@@ -8,16 +8,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "phpunit";
-  version = "13.4.6";
+  version = "13.5.4";
 
   src = fetchFromGitHub {
     owner = "sebastianbergmann";
     repo = "phpunit";
     tag = finalAttrs.version;
-    hash = "sha256-m+lAdrfqvHP6TmOU3cBjLAOtnTEoK2SJHb+8N7aYtb8=";
+    hash = "sha256-IVAhCY6FRicFWMGPpGQvwihe8pjSa8lLBnKAb9muqmQ=";
   };
 
-  vendorHash = "sha256-eU4LeTi/bP1/U+1s6hYzvLNQi5DC7wU7q48tvwy3Z5w=";
+  vendorHash = "sha256-d5El6hojIQiz7Gs5c+JbLrbqNH4CoBsSSUIbvIMRzrk=";
 
   passthru = {
     updateScript = nix-update-script { };
