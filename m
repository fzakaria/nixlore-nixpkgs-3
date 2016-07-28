From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] crux: melpa-stable no longer broken
Date: Thu, 28 Jul 2016 00:04:14 +0000
Message-ID: <17324.patch.a6220b0757cf@nixpkgs.nixlore.dev>
In-Reply-To: <17324@nixpkgs.nixlore.dev>
References: <17324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17324/commits/a6220b0757cf2f6552721174034378cfb75ff2ac
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/emacs-modes/melpa-stable-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
index 20ac4f4c091d..297e04e0e487 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
@@ -56,9 +56,6 @@ self:
       # upstream issue: missing file header
       connection = markBroken super.connection;
 
-      # upstream issue: missing file header
-      crux = markBroken super.crux;
-
       # upstream issue: missing file header
       dictionary = markBroken super.dictionary;
 
