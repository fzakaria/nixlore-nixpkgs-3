From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] x11idle: update rev, sha256 for git fetch
Date: Mon, 26 Feb 2018 15:50:06 +0000
Message-ID: <35676.patch.4d5997d671c1@nixpkgs.nixlore.dev>
In-Reply-To: <35676@nixpkgs.nixlore.dev>
References: <35676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35676/commits/4d5997d671c1cfe87f12da68e52837eab1063b88
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/x11idle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/x11idle/default.nix b/pkgs/tools/misc/x11idle/default.nix
index 771934d2da57..0cc93331bbd8 100644
--- a/pkgs/tools/misc/x11idle/default.nix
+++ b/pkgs/tools/misc/x11idle/default.nix
@@ -5,8 +5,8 @@ stdenv.mkDerivation {
 
   src = fetchgit {
     url = "https://code.orgmode.org/bzg/org-mode.git";
-    rev = "e445894c0d35e670faf1566a3af365e719746172";
-    sha256 = "1pdxn73pdb9fhch7nsr97n8vwbbw5xd47zjxlkxyqcrrc5plx978";
+    rev = "a23be068f64879310fae3d34ebf4cc6b8aaaa4d7";
+    sha256 = "1nn3zqaj43lx5xr2s1dw6ah1sdjy6mz2zsx993p4j58qnb13lvdr";
   };
 
   buildInputs = [ libXScrnSaver libX11 ];
