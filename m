From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] cargo-codspeed: 6.1.0 -> 6.2.0
Date: Fri, 01 Jan 2027 23:22:27 +0000
Message-ID: <610352.patch.ddd1b37987f8@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/ddd1b37987f80d79d595b73c877269a0f73cc832
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-codspeed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-codspeed/package.nix b/pkgs/by-name/ca/cargo-codspeed/package.nix
index fd040da710ad..c8f68d931a7d 100644
--- a/pkgs/by-name/ca/cargo-codspeed/package.nix
+++ b/pkgs/by-name/ca/cargo-codspeed/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-codspeed";
-  version = "6.1.0";
+  version = "6.2.0";
 
   src = fetchFromGitHub {
     owner = "CodSpeedHQ";
     repo = "codspeed-rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-usvpvrmz/+kKov9o48yuUQKg1V0T5t1BSYU3kJpWvaI=";
+    hash = "sha256-wbuMiWgjWvq5nVyv8tLQwxZwhINT89fRNKJhIVXmmz8=";
   };
 
-  cargoHash = "sha256-+3tc9E3BsuilejBSpOmcTiXKfNfRNwafNxnhpO0VLiI=";
+  cargoHash = "sha256-WP8n4V5NMAOlIUYDu7YcU/hxj1z5Qhm1PmrvYb4/u/U=";
 
   nativeBuildInputs = [
     curl
