From: "Alva" <alva@skogen.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oil: add alva as maintainer
Date: Tue, 08 Oct 2019 08:42:41 +0000
Message-ID: <70730.patch.d63593bb4213@nixpkgs.nixlore.dev>
In-Reply-To: <70730@nixpkgs.nixlore.dev>
References: <70730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70730/commits/d63593bb4213a9a2c61b146c5bce8c66db96d7d8
X-GitHub-Login: illfygli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/oil/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/oil/default.nix b/pkgs/shells/oil/default.nix
index c88e012a0c37..d2ecf032d3e4 100644
--- a/pkgs/shells/oil/default.nix
+++ b/pkgs/shells/oil/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
       asl20 # Licence for Oil itself
     ];
 
-    maintainers = with lib.maintainers; [ lheckemann ];
+    maintainers = with lib.maintainers; [ lheckemann alva ];
   };
 
   passthru = {
