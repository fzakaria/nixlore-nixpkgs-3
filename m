From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rx: add filalex77 to maintainers
Date: Mon, 30 Dec 2019 15:29:27 +0000
Message-ID: <76703.patch.d8623a2137b6@nixpkgs.nixlore.dev>
In-Reply-To: <76703@nixpkgs.nixlore.dev>
References: <76703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76703/commits/d8623a2137b603635f0e76d1971a142de8032806
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/rx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/rx/default.nix b/pkgs/applications/graphics/rx/default.nix
index 92dc8291b72e..434f3abf4190 100644
--- a/pkgs/applications/graphics/rx/default.nix
+++ b/pkgs/applications/graphics/rx/default.nix
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage rec {
     description = "Modern and extensible pixel editor implemented in Rust";
     homepage = "https://cloudhead.io/rx/";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ minijackson ];
+    maintainers = with maintainers; [ minijackson filalex77 ];
     platforms = platforms.all;
   };
 }
