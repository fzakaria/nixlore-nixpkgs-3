From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mo: 3.0.5 -> 4.1.1
Date: Mon, 21 Dec 2026 20:08:56 +0000
Message-ID: <605687.patch.670b130772ee@nixpkgs.nixlore.dev>
In-Reply-To: <605687@nixpkgs.nixlore.dev>
References: <605687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605687/commits/670b130772ee7a41a1cdc5b261940bc31fbf35ff
X-GitHub-Login: r-ryantm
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
