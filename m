From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] melpaStablePackages.rcirc-menu: mark broken
Date: Wed, 27 Dec 2017 14:02:57 +0000
Message-ID: <33108.patch.4eb60747556e@nixpkgs.nixlore.dev>
In-Reply-To: <33108@nixpkgs.nixlore.dev>
References: <33108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33108/commits/4eb60747556e7901d6fbf85c01f6edd9e72e746b
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/emacs-modes/melpa-stable-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
index a2ba794933ea..6d23d508228b 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
@@ -164,6 +164,9 @@ self:
       # upstream issue: missing file header
       qiita = markBroken super.qiita;
 
+      # upstream issue: missing file header
+      rcirc-menu = markBroken super.rcirc-menu;
+
       # upstream issue: missing file header
       speech-tagger = markBroken super.speech-tagger;
 
