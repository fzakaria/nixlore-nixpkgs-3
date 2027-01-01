From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gumbo: 0.14.1 -> 0.14.2
Date: Fri, 01 Jan 2027 15:43:15 +0000
Message-ID: <610198.patch.fa75db108885@nixpkgs.nixlore.dev>
In-Reply-To: <610198@nixpkgs.nixlore.dev>
References: <610198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610198/commits/fa75db108885fbd4bd74c4acb77496dd3f84ab60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gumbo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/gumbo/package.nix b/pkgs/by-name/gu/gumbo/package.nix
index 04eef3dc9616..fe5daec020bc 100644
--- a/pkgs/by-name/gu/gumbo/package.nix
+++ b/pkgs/by-name/gu/gumbo/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gumbo";
-  version = "0.14.1";
+  version = "0.14.2";
 
   src = fetchFromCodeberg {
     owner = "gumbo-parser";
     repo = "gumbo-parser";
     rev = finalAttrs.version;
-    hash = "sha256-ir63pDxENWAz1PNPBfjev2Sg46yaRNkE6cBjeuIudfY=";
+    hash = "sha256-55At4jOWZs0cRMA2HGOuo8kTEsjax5la0fP17+VD0lo=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
