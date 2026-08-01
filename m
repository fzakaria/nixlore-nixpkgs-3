From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passt: 2026_07_16.090d739 -> 2026_12_23.4f22a85
Date: Sat, 01 Aug 2026 01:57:36 +0000
Message-ID: <547950.patch.cbdd7c8905c9@nixpkgs.nixlore.dev>
In-Reply-To: <547950@nixpkgs.nixlore.dev>
References: <547950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547950/commits/cbdd7c8905c9cb9ac1ab6b9e9e92f482bb68d5be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/passt/package.nix b/pkgs/by-name/pa/passt/package.nix
index 67a4d07213d3..aabc9bffe660 100644
--- a/pkgs/by-name/pa/passt/package.nix
+++ b/pkgs/by-name/pa/passt/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "passt";
-  version = "2026_07_16.090d739";
+  version = "2026_12_23.4f22a85";
 
   src = fetchurl {
     url = "https://passt.top/passt/snapshot/passt-${finalAttrs.version}.tar.gz";
-    hash = "sha256-UD4fkctSqMDQTmZxpmBjR1uKLV0Lf9QoqtSK1u8EQ+4=";
+    hash = "sha256-spgtD4bB6wAs3Hd3aOMttJW+K+gHru2GNmkvuieIjic=";
   };
 
   separateDebugInfo = true;
