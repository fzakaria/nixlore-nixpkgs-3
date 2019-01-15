From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] cmtk: init at 3.3.1
Date: Tue, 15 Jan 2019 23:17:17 +0000
Message-ID: <54016.patch.7b3006a25959@nixpkgs.nixlore.dev>
In-Reply-To: <54016@nixpkgs.nixlore.dev>
References: <54016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54016/commits/7b3006a25959ed57dae1667f84cef5c993674a7c
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/cmtk/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/cmtk/default.nix b/pkgs/applications/science/biology/cmtk/default.nix
index 30116ea56f85..ed661db23e0a 100644
--- a/pkgs/applications/science/biology/cmtk/default.nix
+++ b/pkgs/applications/science/biology/cmtk/default.nix
@@ -15,8 +15,9 @@ stdenv.mkDerivation rec {
     description     = "Computational Morphometry Toolkit ";
     longDescription = ''A software toolkit for computational morphometry of
       biomedical images, CMTK comprises a set of command line tools and a
-      back-end general-purpose library for processing and I/O.'';
+      back-end general-purpose library for processing and I/O'';
     maintainers = with maintainers; [ tbenst ];
+    platforms = platforms.all;
     license     = licenses.gpl3;
     homepage    = https://www.nitrc.org/projects/cmtk/;
   };
