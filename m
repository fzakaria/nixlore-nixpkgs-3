From: "Antono Vasiljev" <self@antono.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Reordered alphabetically
Date: Fri, 22 Jun 2012 22:57:39 +0000
Message-ID: <19.patch.bca195dcb84b@nixpkgs.nixlore.dev>
In-Reply-To: <19@nixpkgs.nixlore.dev>
References: <19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19/commits/bca195dcb84b80662c20c1fbeabe6eb9e15d6114
X-GitHub-Login: antono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5cddfc5fcb1b..45df41e84bd6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6207,14 +6207,14 @@ let
 
   ttf_bitstream_vera = callPackage ../data/fonts/ttf-bitstream-vera { };
 
+  ubuntu_font_family = callPackage ../data/fonts/ubuntu-font-family { };
+
   ucsFonts = callPackage ../data/fonts/ucs-fonts { };
 
   unifont = callPackage ../data/fonts/unifont { };
 
   vistafonts = callPackage ../data/fonts/vista-fonts { };
 
-  ubuntu_font_family = callPackage ../data/fonts/ubuntu-font-family { };
-
   wqy_zenhei = callPackage ../data/fonts/wqy-zenhei { };
 
   xhtml1 = callPackage ../data/sgml+xml/schemas/xml-dtd/xhtml1 { };
