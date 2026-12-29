From: "pchabros" <pawel.chabros@yahoo.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rstudio-server: fix typo in `rsessionExtraConfig` description
Date: Tue, 29 Dec 2026 12:35:56 +0000
Message-ID: <608915.patch.837810500b26@nixpkgs.nixlore.dev>
In-Reply-To: <608915@nixpkgs.nixlore.dev>
References: <608915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608915/commits/837810500b26959cde0121a87a9e32823dbd2f8f
X-GitHub-Login: pchabros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/rstudio-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/rstudio-server/default.nix b/nixos/modules/services/development/rstudio-server/default.nix
index 3742b2878b38..901a9e49ba8b 100644
--- a/nixos/modules/services/development/rstudio-server/default.nix
+++ b/nixos/modules/services/development/rstudio-server/default.nix
@@ -59,7 +59,7 @@ in
       type = lib.types.str;
       default = "";
       description = ''
-        Extra contents for resssion.conf.
+        Extra contents for rsession.conf.
       '';
     };
 
