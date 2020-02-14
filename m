From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] stevenblack-hosts: added mantainer
Date: Fri, 14 Feb 2020 13:11:26 +0000
Message-ID: <80113.patch.fbd93149e167@nixpkgs.nixlore.dev>
In-Reply-To: <80113@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113/commits/fbd93149e1672b2f8c225f8ee06a861377dd31d6
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/StevenBlack-hosts/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/StevenBlack-hosts/default.nix b/pkgs/applications/networking/StevenBlack-hosts/default.nix
index dcd38e144633..44459f5a5734 100644
--- a/pkgs/applications/networking/StevenBlack-hosts/default.nix
+++ b/pkgs/applications/networking/StevenBlack-hosts/default.nix
@@ -45,5 +45,6 @@ stdenvNoCC.mkDerivation rec {
     # https://github.com/StevenBlack/hosts#sources-of-hosts-data-unified-in-this-variant
     license = licenses.unfreeRedistributable;
     platforms = platforms.all;
+    mantainers = [ mantainers.pasqui23 ];
   };
 }
