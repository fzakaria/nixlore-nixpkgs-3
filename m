From: "tbenst" <sol@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] added cmtk
Date: Tue, 15 Jan 2019 23:17:13 +0000
Message-ID: <54016.patch.c61566fa8259@nixpkgs.nixlore.dev>
In-Reply-To: <54016@nixpkgs.nixlore.dev>
References: <54016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54016/commits/c61566fa8259c5e28f4408603e99511e941aa934
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/cmtk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/biology/cmtk/default.nix b/pkgs/applications/science/biology/cmtk/default.nix
index d3d202f7d0cf..0a7970b3ef8e 100644
--- a/pkgs/applications/science/biology/cmtk/default.nix
+++ b/pkgs/applications/science/biology/cmtk/default.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation {
     longDescription = ''A software toolkit for computational morphometry of
       biomedical images, CMTK comprises a set of command line tools and a
       back-end general-purpose library for processing and I/O.'';
+    maintainers = with maintainers; [ tbenst ];
     license     = licenses.gpl3;
     homepage    = https://www.nitrc.org/projects/cmtk/;
   };
