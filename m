From: "Raffael Mancini" <raffael@mancini.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Fixed typo
Date: Fri, 24 Oct 2014 13:39:02 +0000
Message-ID: <4653.patch.e597ab15b35f@nixpkgs.nixlore.dev>
In-Reply-To: <4653@nixpkgs.nixlore.dev>
References: <4653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4653/commits/e597ab15b35f95e06dfc10160c76d1a45aecbc2f
X-GitHub-Login: sepi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9195982ada92..2ceca39dde70 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2621,7 +2621,7 @@ let
         A Python binding to Poppler-Qt4 that aims for completeness
         and for being actively maintained.
       '';
-      license = licenses.lgpl31Plus;
+      license = licenses.lgpl21Plus;
       maintainers = [ maintainers.sepi ];
       platforms = platforms.all;
     };
