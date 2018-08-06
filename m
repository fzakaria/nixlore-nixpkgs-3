From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] emacs-link: upstream is OK again
Date: Mon, 06 Aug 2018 08:57:30 +0000
Message-ID: <44543.patch.bcbfed377edb@nixpkgs.nixlore.dev>
In-Reply-To: <44543@nixpkgs.nixlore.dev>
References: <44543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44543/commits/bcbfed377edb82ddc2321d70110e7499dbda1ed3
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/melpa-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index 1fbff18901fe..023e99dacd36 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -126,9 +126,6 @@ self:
       # upstream issue: missing file header
       jsfmt = markBroken super.jsfmt;
 
-      # upstream issue: missing file header
-      link = markBroken super.link;
-
       # upstream issue: missing file header
       maxframe = markBroken super.maxframe;
 
