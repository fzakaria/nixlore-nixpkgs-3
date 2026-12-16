From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.ghostel: 0.68.0 -> 0.69.0
Date: Wed, 16 Dec 2026 21:19:42 +0000
Message-ID: <603410.patch.a355ef435f03@nixpkgs.nixlore.dev>
In-Reply-To: <603410@nixpkgs.nixlore.dev>
References: <603410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603410/commits/a355ef435f03ded8f3e2dcb8965d47ebb7c088af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/ghostel/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
index bb2b5625933e..a768a9e4bfab 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
@@ -58,13 +58,13 @@ in
 melpaBuild (finalAttrs: {
   pname = "ghostel";
 
-  version = "0.68.0";
+  version = "0.69.0";
 
   src = fetchFromGitHub {
     owner = "dakra";
     repo = "ghostel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HkvBuLGQIayE97UHECIAlcyXiCeR46DegN45wsnWieo=";
+    hash = "sha256-Oy90tuKq/fXk5trOPtlAjbTuSxftKiNlgGam4f3zvAY=";
   };
 
   # these can be put into mkModule, but we put them here to ease user overrideAttrs
