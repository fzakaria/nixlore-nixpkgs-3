From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] idrisPackages.descncrunch: Mark as broken
Date: Mon, 02 Jul 2018 04:49:11 +0000
Message-ID: <42861.patch.603d989ef448@nixpkgs.nixlore.dev>
In-Reply-To: <42861@nixpkgs.nixlore.dev>
References: <42861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42861/commits/603d989ef4480871f2b4f79acadc95329349382c
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/descncrunch.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/idris-modules/descncrunch.nix b/pkgs/development/idris-modules/descncrunch.nix
index 93211dbdacb1..8c808447f64c 100644
--- a/pkgs/development/idris-modules/descncrunch.nix
+++ b/pkgs/development/idris-modules/descncrunch.nix
@@ -21,5 +21,6 @@ build-idris-package  {
     homepage = https://github.com/ahmadsalim/desc-n-crunch;
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.brainrape ];
+    broken = true;
   };
 }
