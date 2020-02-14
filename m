From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] dtevenblack-hosts:fix mantainers
Date: Fri, 14 Feb 2020 13:11:30 +0000
Message-ID: <80113.patch.3138e3676b2f@nixpkgs.nixlore.dev>
In-Reply-To: <80113@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113/commits/3138e3676b2fcf55ff114d9c3eec8f8524bebd78
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/StevenBlack-hosts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/StevenBlack-hosts/default.nix b/pkgs/applications/networking/StevenBlack-hosts/default.nix
index 810b2cf0602c..b84c135c2590 100644
--- a/pkgs/applications/networking/StevenBlack-hosts/default.nix
+++ b/pkgs/applications/networking/StevenBlack-hosts/default.nix
@@ -56,6 +56,6 @@ stdenvNoCC.mkDerivation rec {
     # https://github.com/StevenBlack/hosts#sources-of-hosts-data-unified-in-this-variant
     license = licenses.unfreeRedistributable;
     platforms = platforms.all;
-    mantainers = [ mantainers.pasqui23 ];
+    maintainers = [ mantainers.pasqui23 ];
   };
 }
