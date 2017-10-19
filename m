From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Remove trailing period from description per contribution guidelines.
Date: Thu, 19 Oct 2017 06:27:18 +0000
Message-ID: <30568.patch.6bfa45997b9b@nixpkgs.nixlore.dev>
In-Reply-To: <30568@nixpkgs.nixlore.dev>
References: <30568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30568/commits/6bfa45997b9bb5c177082d45682ed223c932a123
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/theft/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/theft/default.nix b/pkgs/development/libraries/theft/default.nix
index 909df510dff7..345401dfa760 100644
--- a/pkgs/development/libraries/theft/default.nix
+++ b/pkgs/development/libraries/theft/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     '';
   
   meta = {
-    description = "A C library for property-based testing.";
+    description = "A C library for property-based testing";
     platforms = stdenv.lib.platforms.linux;
     homepage = "http://github.com/silentbicycle/theft/";
     license = stdenv.lib.licenses.isc;
