From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] html2text: 2.4.0 -> 2.5.0
Date: Mon, 21 Dec 2026 00:59:50 +0000
Message-ID: <605291.patch.a696be3d6bda@nixpkgs.nixlore.dev>
In-Reply-To: <605291@nixpkgs.nixlore.dev>
References: <605291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605291/commits/a696be3d6bda8b10cc9ab3138d2aea1b5c269893
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/html2text/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/html2text/package.nix b/pkgs/by-name/ht/html2text/package.nix
index eeba214de0e5..99559e8cb0ca 100644
--- a/pkgs/by-name/ht/html2text/package.nix
+++ b/pkgs/by-name/ht/html2text/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "html2text";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitLab {
     owner = "grobian";
     repo = "html2text";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-C229ogU2YStXWizb51whQXc6oSkVnclnOeJYlIMvHWM=";
+    hash = "sha256-nhlHuz2PKEK6QmLQIgwujAJhKJhLCaC15N8SGt6gWSE=";
   };
 
   nativeBuildInputs = [
