From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass-jsonapi: 1.17.6 -> 1.17.8
Date: Thu, 17 Dec 2026 12:16:37 +0000
Message-ID: <603659.patch.f849f61e7a49@nixpkgs.nixlore.dev>
In-Reply-To: <603659@nixpkgs.nixlore.dev>
References: <603659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603659/commits/f849f61e7a49ad0b2a9b8aabd2dac75c4b11215d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-jsonapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
index 48218bd55137..bd63f617876d 100644
--- a/pkgs/by-name/go/gopass-jsonapi/package.nix
+++ b/pkgs/by-name/go/gopass-jsonapi/package.nix
@@ -25,16 +25,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gopass-jsonapi";
-  version = "1.17.6";
+  version = "1.17.8";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-jsonapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qdFYqIgyciPmOhHmLnvAugYW19oDtnuu5egyfkTu9es=";
+    hash = "sha256-zTgwuOxKdNrQI2HC9/41oYCQ72Go4fOAgc4ZNGpjGwQ=";
   };
 
-  vendorHash = "sha256-UXwr4Qpb05QJhmwUwxvS2v1YuV1MGiC+Q5v+sZg0uL4=";
+  vendorHash = "sha256-pSLwa63rcdW5H+5vuS5NSdBi3ILx8ZEhr6sfxp2RLvs=";
 
   subPackages = [ "." ];
 
