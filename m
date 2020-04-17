From: "Tony O" <822863+bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sv-kalendar: fix meta
Date: Fri, 17 Apr 2020 18:03:53 +0000
Message-ID: <85453.patch.39b1de0fbfe1@nixpkgs.nixlore.dev>
In-Reply-To: <85453@nixpkgs.nixlore.dev>
References: <85453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85453/commits/39b1de0fbfe1b6a642b2600799488223065dcfcc
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/sv-kalender/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs-modes/sv-kalender/default.nix b/pkgs/applications/editors/emacs-modes/sv-kalender/default.nix
index bcd947983a34..211be0a90897 100644
--- a/pkgs/applications/editors/emacs-modes/sv-kalender/default.nix
+++ b/pkgs/applications/editors/emacs-modes/sv-kalender/default.nix
@@ -17,6 +17,6 @@ trivialBuild {
     homepage = "http://bigwalter.net/daniel/elisp/sv-kalender.el";
     platforms = platforms.all;
     license = licenses.gpl3Plus;
-    maintainers = [ maintainer.rycee ];
+    maintainers = [ maintainers.rycee ];
   };
 }
