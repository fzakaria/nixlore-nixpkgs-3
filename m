From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-cola: changed platform to Linux only
Date: Fri, 08 May 2015 11:42:18 +0000
Message-ID: <7760.patch.9254ee082eab@nixpkgs.nixlore.dev>
In-Reply-To: <7760@nixpkgs.nixlore.dev>
References: <7760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7760/commits/9254ee082eab66aaed9e4450120a03f67af62dd0
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git-cola/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-cola/default.nix b/pkgs/applications/version-management/git-and-tools/git-cola/default.nix
index eee17911cea8..a43bd8d3a373 100644
--- a/pkgs/applications/version-management/git-and-tools/git-cola/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-cola/default.nix
@@ -30,7 +30,7 @@ pythonPackages.buildPythonPackage rec {
     homepage = https://github.com/git-cola/git-cola;
     description = "A sleek and powerful Git GUI";
     license = licenses.gpl2;
-    platforms = platforms.all;
+    platforms = platforms.linux;
     maintainers = [ maintainers.bobvanderlinden ];
   };
 }
