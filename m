From: "Sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fixup
Date: Thu, 07 May 2020 23:19:23 +0000
Message-ID: <87224.patch.877af721616e@nixpkgs.nixlore.dev>
In-Reply-To: <87224@nixpkgs.nixlore.dev>
References: <87224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87224/commits/877af721616e5989b0826e01fdda37b02309679d
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: puzzlewolf <23097564+puzzlewolf@users.noreply.github.com>
---
 pkgs/applications/science/logic/isabelle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
index e40d93c21a64..a12d75eabbe9 100644
--- a/pkgs/applications/science/logic/isabelle/default.nix
+++ b/pkgs/applications/science/logic/isabelle/default.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://isabelle.in.tum.de/";
     license = licenses.bsd3;
-    maintainers = [ lib.maintainers.jwiegley ];
+    maintainers = [ maintainers.jwiegley ];
     platforms = platforms.linux;
   };
 }
