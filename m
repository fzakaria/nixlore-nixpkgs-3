From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporal-ui-server: 2.60.1 -> 2.61.0
Date: Wed, 23 Dec 2026 21:49:35 +0000
Message-ID: <606660.patch.c75b3b4c0047@nixpkgs.nixlore.dev>
In-Reply-To: <606660@nixpkgs.nixlore.dev>
References: <606660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606660/commits/c75b3b4c00473485852c628a027745fe8ce0d9d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal-ui-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/temporal-ui-server/package.nix b/pkgs/by-name/te/temporal-ui-server/package.nix
index e87d73360935..d185e177de7a 100644
--- a/pkgs/by-name/te/temporal-ui-server/package.nix
+++ b/pkgs/by-name/te/temporal-ui-server/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "temporal-ui-server";
-  version = "2.60.1";
+  version = "2.61.0";
 
   src = fetchFromGitHub {
     owner = "temporalio";
     repo = "ui-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yRDjNrem1TlJ+/A4HJXLQMU2jUal+czVoK9zGp/7jhA=";
+    hash = "sha256-hKpQRPxcRG6sNJPD2hppaUep/22irxu9Rg8xXWRTyfI=";
   };
 
   vendorHash = "sha256-hyhJCWyy9bUBGnyFR3cnxTkgtNSNn+Gde9S+ckmyvSk=";
