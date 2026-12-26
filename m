From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/81] mo: 3.0.5 -> 4.1.1
Date: Sat, 26 Dec 2026 17:02:20 +0000
Message-ID: <607698.patch.670b130772ee@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/670b130772ee7a41a1cdc5b261940bc31fbf35ff
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mo/package.nix b/pkgs/by-name/mo/mo/package.nix
index f8abc2bebb5c..5b65510f000c 100644
--- a/pkgs/by-name/mo/mo/package.nix
+++ b/pkgs/by-name/mo/mo/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mo";
-  version = "3.0.5";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "tests-always-included";
     repo = "mo";
     rev = finalAttrs.version;
-    hash = "sha256-CFAvTpziKzSkdomvCf8PPXYbYcJxjB4EValz2RdD2b0=";
+    hash = "sha256-Bp5ssRSvd0RNpXHlAAvgYT111cJSeb21Kxm5KiRk3S4=";
   };
 
   dontConfigure = true;
