From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mint: add filalex77 to maintainers
Date: Tue, 03 Dec 2019 16:01:58 +0000
Message-ID: <74921.patch.346304648492@nixpkgs.nixlore.dev>
In-Reply-To: <74921@nixpkgs.nixlore.dev>
References: <74921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74921/commits/34630464849235478d753f486b531c00809c9b2a
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mint/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/mint/default.nix b/pkgs/development/compilers/mint/default.nix
index db09906bb2a8..d9aba18c95a9 100644
--- a/pkgs/development/compilers/mint/default.nix
+++ b/pkgs/development/compilers/mint/default.nix
@@ -22,6 +22,6 @@ crystal.buildCrystalPackage rec {
     description = "A refreshing language for the front-end web";
     homepage = "https://mint-lang.com/";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ manveru ];
+    maintainers = with maintainers; [ manveru filalex77 ];
   };
 }
