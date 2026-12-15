From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] croc: 11.6.8 -> 11.7.3
Date: Tue, 15 Dec 2026 21:39:59 +0000
Message-ID: <602968.patch.2f4893cf4d5d@nixpkgs.nixlore.dev>
In-Reply-To: <602968@nixpkgs.nixlore.dev>
References: <602968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602968/commits/2f4893cf4d5d2cc43f1106d9747d1b9823e6b529
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/croc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix
index 99ceb1077aa4..71e3edd01be5 100644
--- a/pkgs/by-name/cr/croc/package.nix
+++ b/pkgs/by-name/cr/croc/package.nix
@@ -11,16 +11,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "croc";
-  version = "11.6.8";
+  version = "11.7.3";
 
   src = fetchFromGitHub {
     owner = "schollz";
     repo = "croc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-X9BCzMoMSb3tBdVtcFDkcyjB3FfW6/nXA81m0iVXamY=";
+    hash = "sha256-xpbPyK9sfl0A4xDZVsYaSDWLPXtggTHiXkphDXErDhk=";
   };
 
-  vendorHash = "sha256-LTP3yEvofb82JR3KYjcfPP92HOv1QHseDRljHTCT5dc=";
+  vendorHash = "sha256-z0mlWklq4CBFP9ZEg7wNs4Cg5Hf2LhxJq0AYZ/NSnBU=";
 
   subPackages = [ "." ];
 
