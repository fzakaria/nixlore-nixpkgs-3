From: "MERCIER Michael" <michael.mercier@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix typo
Date: Mon, 27 Nov 2017 17:02:19 +0000
Message-ID: <32114.patch.42ec4556bd30@nixpkgs.nixlore.dev>
In-Reply-To: <32114@nixpkgs.nixlore.dev>
References: <32114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32114/commits/42ec4556bd30acd3da056f50161f1c5700ee5324
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/simgrid/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
index 677fbcf8fa5d..34ff510e1d8b 100644
--- a/pkgs/applications/science/misc/simgrid/default.nix
+++ b/pkgs/applications/science/misc/simgrid/default.nix
@@ -110,7 +110,7 @@ stdenv.mkDerivation rec {
          network of workstations to Computational Grids.
       '';
     homepage = http://simgrid.gforge.inria.fr/;
-    maintainers = with maitainers; [ mickours ];
+    maintainers = with maintainers; [ mickours ];
     platforms = platforms.x86_64;
     license = licenses.lgpl2Plus;
   };
