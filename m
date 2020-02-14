From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] stevenblack-hosts:fix formatting
Date: Fri, 14 Feb 2020 13:11:29 +0000
Message-ID: <80113.patch.7d7290217b6d@nixpkgs.nixlore.dev>
In-Reply-To: <80113@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113/commits/7d7290217b6d35f50569cc4a94e986ed99934a43
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/StevenBlack-hosts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/StevenBlack-hosts/default.nix b/pkgs/applications/networking/StevenBlack-hosts/default.nix
index 896608fb59bc..810b2cf0602c 100644
--- a/pkgs/applications/networking/StevenBlack-hosts/default.nix
+++ b/pkgs/applications/networking/StevenBlack-hosts/default.nix
@@ -44,7 +44,7 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     odir=$out/share/StevenBlack-hosts
     mkdir -p $odir
-    cp {.,$odir}/hosts
+    cp ./hosts $odir/hosts
   '';
 
   meta = with lib;{
