From: "GRBurst" <4647221+GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Prefix version with unstable
Date: Fri, 01 May 2020 09:21:57 +0000
Message-ID: <86450.patch.29ea4c3f5e73@nixpkgs.nixlore.dev>
In-Reply-To: <86450@nixpkgs.nixlore.dev>
References: <86450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86450/commits/29ea4c3f5e73622b2790686024781de2a8a34682
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/data/fonts/bront/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/bront/default.nix b/pkgs/data/fonts/bront/default.nix
index fb2f080104cb..d21c820f127b 100644
--- a/pkgs/data/fonts/bront/default.nix
+++ b/pkgs/data/fonts/bront/default.nix
@@ -2,7 +2,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "bront_fonts";
-  version = "2015-06-28";
+  version = "unstable-2015-06-28";
 
   src = fetchFromGitHub {
     owner = "chrismwendt";
