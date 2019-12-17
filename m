From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tuir: add matthiasbeyer as a maintainer
Date: Tue, 17 Dec 2019 12:36:40 +0000
Message-ID: <75817.patch.687e31c68880@nixpkgs.nixlore.dev>
In-Reply-To: <75817@nixpkgs.nixlore.dev>
References: <75817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75817/commits/687e31c68880cccb6f16954b5647a7ac7cd9e202
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/misc/tuir/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/tuir/default.nix b/pkgs/applications/misc/tuir/default.nix
index d6cb2daa8811..e479dc26f175 100644
--- a/pkgs/applications/misc/tuir/default.nix
+++ b/pkgs/applications/misc/tuir/default.nix
@@ -27,6 +27,6 @@ buildPythonApplication rec {
     description = "Browse Reddit from your Terminal (fork of rtv)";
     homepage = "https://gitlab.com/ajak/tuir/";
     license = licenses.mit;
-    maintainers = with maintainers; [ filalex77 ];
+    maintainers = with maintainers; [ filalex77 matthiasbeyer ];
   };
 }
