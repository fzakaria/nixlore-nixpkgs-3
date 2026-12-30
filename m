From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-quick-stats: 2.11.0 -> 3.0.0
Date: Wed, 30 Dec 2026 00:44:43 +0000
Message-ID: <609222.patch.a1cf18637892@nixpkgs.nixlore.dev>
In-Reply-To: <609222@nixpkgs.nixlore.dev>
References: <609222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609222/commits/a1cf18637892f247163fad80407a09e13a8f7d5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-quick-stats/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-quick-stats/package.nix b/pkgs/by-name/gi/git-quick-stats/package.nix
index cc8277a5aa39..762110fea124 100644
--- a/pkgs/by-name/gi/git-quick-stats/package.nix
+++ b/pkgs/by-name/gi/git-quick-stats/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "git-quick-stats";
-  version = "2.11.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     repo = "git-quick-stats";
     owner = "git-quick-stats";
     rev = finalAttrs.version;
-    sha256 = "sha256-QWWIRhQ7OYtNoaApb+6B80NASngsjcZL7whpQF2Lpus=";
+    sha256 = "sha256-ifJ3Nboq18z8+rLSa03p7T0hGrlzT0hjW4T5m8MZiDo=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
