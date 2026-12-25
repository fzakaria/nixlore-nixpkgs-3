From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.protobuf: 5.37.0 -> 5.37.1
Date: Fri, 25 Dec 2026 08:18:07 +0000
Message-ID: <607144.patch.c88c712a8921@nixpkgs.nixlore.dev>
In-Reply-To: <607144@nixpkgs.nixlore.dev>
References: <607144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607144/commits/c88c712a8921457029d946204726068b18951be4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/protobuf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/protobuf/default.nix b/pkgs/development/php-packages/protobuf/default.nix
index 6539a900838a..9835a6246c64 100644
--- a/pkgs/development/php-packages/protobuf/default.nix
+++ b/pkgs/development/php-packages/protobuf/default.nix
@@ -8,8 +8,8 @@
 buildPecl {
   pname = "protobuf";
 
-  version = "5.37.0";
-  sha256 = "sha256-4i8nEN1gu98Ag9Gc5+N34i7Qu29yCi9ojk6Uqyz+0DI=";
+  version = "5.37.1";
+  sha256 = "sha256-jEQUcjpRaHWSG20UAEjCf1KN22vbEnlQasrTbJMk8jg=";
 
   buildInputs = [ pcre2 ];
 
