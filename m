From: "kaikundrat" <340632580+kaikundrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] pdfmm: add kaikundrat as maintainer
Date: Thu, 26 Nov 2026 14:42:04 +0000
Message-ID: <593662.patch.4cc6bbc84184@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/4cc6bbc84184f729c92d8b9606757a13cd29e115
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144204.2aQkXdRAJHgrYM0AAs44L3MkDGnrY9X5mm4ap8BnCGQ@z>

---
 maintainers/maintainer-list.nix   | 1 -
 pkgs/by-name/pd/pdfmm/package.nix | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bbd1f53019b6..110ae4a64860 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15094,7 +15094,6 @@
     github = "kaikundrat";
     githubId = 340632580;
   };
-
   kaistarkk = {
     github = "KaiStarkk";
     githubId = 1722064;
diff --git a/pkgs/by-name/pd/pdfmm/package.nix b/pkgs/by-name/pd/pdfmm/package.nix
index 631603b98a66..a97caa3456b5 100644
--- a/pkgs/by-name/pd/pdfmm/package.nix
+++ b/pkgs/by-name/pd/pdfmm/package.nix
@@ -53,7 +53,7 @@ resholve.mkDerivation (finalAttrs: {
     description = "Graphical assistant to reduce the size of a PDF file";
     homepage = "https://github.com/jpfleury/pdfmm";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kaikundrat ];
     mainProgram = "pdfmm";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
