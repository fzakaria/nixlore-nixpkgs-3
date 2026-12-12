From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporal-ui-server: 2.58.1 -> 2.60.1
Date: Sat, 12 Dec 2026 20:51:51 +0000
Message-ID: <601535.patch.7b7c0ab9160d@nixpkgs.nixlore.dev>
In-Reply-To: <601535@nixpkgs.nixlore.dev>
References: <601535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601535/commits/7b7c0ab9160d6ff4e0d2f1d8f2d8ed7f5cbf53e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212205151.NX1k_w91qZPgm8zUu9b1XVlWfGRLspJmPccWG7STjdk@z>

---
 pkgs/by-name/te/temporal-ui-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/temporal-ui-server/package.nix b/pkgs/by-name/te/temporal-ui-server/package.nix
index 14a4bb9d4e22..e87d73360935 100644
--- a/pkgs/by-name/te/temporal-ui-server/package.nix
+++ b/pkgs/by-name/te/temporal-ui-server/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "temporal-ui-server";
-  version = "2.58.1";
+  version = "2.60.1";
 
   src = fetchFromGitHub {
     owner = "temporalio";
     repo = "ui-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yK81GQA5ay6FKtMTmKxksEvF6y0Hpe8xzW+Cura1hlI=";
+    hash = "sha256-yRDjNrem1TlJ+/A4HJXLQMU2jUal+czVoK9zGp/7jhA=";
   };
 
-  vendorHash = "sha256-h9hxEaINz5sEVpdYEKpTrgOfPFn+h87FpvBh76Y8R+I=";
+  vendorHash = "sha256-hyhJCWyy9bUBGnyFR3cnxTkgtNSNn+Gde9S+ckmyvSk=";
 
   postInstall = ''
     mv $out/bin/server $out/bin/temporal-ui-server
