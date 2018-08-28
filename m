From: "countingsort" <niclas@countingsort.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixed typo
Date: Tue, 28 Aug 2018 19:14:24 +0000
Message-ID: <45714.patch.1f21d9d53ab0@nixpkgs.nixlore.dev>
In-Reply-To: <45714@nixpkgs.nixlore.dev>
References: <45714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45714/commits/1f21d9d53ab0ad4d32a13b000d0a9563342eed5c
X-GitHub-Login: buffet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/bunny/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/bunny/default.nix b/pkgs/tools/package-management/bunny/default.nix
index 39b73797f39f..c73f3fb524cd 100644
--- a/pkgs/tools/package-management/bunny/default.nix
+++ b/pkgs/tools/package-management/bunny/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "A simple shell script wrapper around multiple package managers";
     homepage = https://gitlab.com/tim241/bunny;
-    licenses = licenses.gpl3;
+    license = licenses.gpl3;
     platforms = platforms.all;
     maintainers = with maintainers; [ countingsort ];
   };
