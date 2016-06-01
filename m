From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] seafile: typo fix
Date: Wed, 01 Jun 2016 15:07:02 +0000
Message-ID: <15900.patch.788a3101fe59@nixpkgs.nixlore.dev>
In-Reply-To: <15900@nixpkgs.nixlore.dev>
References: <15900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15900/commits/788a3101fe5995dbbfb63a73b9634fc6b08b10f0
X-GitHub-Login: h2horn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/seafile.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
index f503a370cbb6..bb8af0d93840 100644
--- a/nixos/modules/services/networking/seafile.nix
+++ b/nixos/modules/services/networking/seafile.nix
@@ -63,7 +63,7 @@ in {
       type = types.string;
       default = "127.0.0.1";
       description = ''
-        The tcp port used by ccnet.
+        The tcp address used by ccnet.
       '';
     };
 
