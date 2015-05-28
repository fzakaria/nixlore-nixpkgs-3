From: "Sami BOUHLEL" <sami.bouhlel@predictix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added support for boto 2.38.0
Date: Thu, 28 May 2015 20:35:18 +0000
Message-ID: <8048.patch.fb310a6998fa@nixpkgs.nixlore.dev>
In-Reply-To: <8048@nixpkgs.nixlore.dev>
References: <8048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8048/commits/fb310a6998fa39162fba94ddd205177a3c59710d
X-GitHub-Login: Bsami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b95c90efab3f..542555fdebd6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1298,7 +1298,7 @@ let
 
     src = pkgs.fetchurl {
       url = "https://github.com/boto/boto/archive/${version}.tar.gz";
-      sha256 = "f2659f9b9d4f183a997ad0fc87f99f8cd3998df887fdadd3b776dada2b1df550";
+      sha256 = "0l7m3lmxmnknnz9svzc7z26rklwckzwqgz6hgackl62gkndryrgj";
     };
 
     checkPhase = ''
