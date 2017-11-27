From: "MERCIER Michael" <michael.mercier@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add myself as maintainer
Date: Mon, 27 Nov 2017 17:02:18 +0000
Message-ID: <32114.patch.8fa00adf1ab5@nixpkgs.nixlore.dev>
In-Reply-To: <32114@nixpkgs.nixlore.dev>
References: <32114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32114/commits/8fa00adf1ab50b4fc938d068c0f5193049bc1439
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                | 1 +
 pkgs/applications/science/misc/simgrid/default.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 509f2da8a4bc..08f69e7daee6 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -414,6 +414,7 @@
   michaelpj = "Michael Peyton Jones <michaelpj@gmail.com>";
   michalrus = "Michal Rus <m@michalrus.com>";
   michelk = "Michel Kuhlmann <michel@kuhlmanns.info>";
+  mickours = "Michael Mercier <mickours@gmail.com<";
   midchildan = "midchildan <midchildan+nix@gmail.com>";
   mikefaille = "Michaël Faille <michael@faille.io>";
   mikoim = "Eshin Kunishima <ek@esh.ink>";
diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
index 7b01d4399e1b..677fbcf8fa5d 100644
--- a/pkgs/applications/science/misc/simgrid/default.nix
+++ b/pkgs/applications/science/misc/simgrid/default.nix
@@ -110,7 +110,7 @@ stdenv.mkDerivation rec {
          network of workstations to Computational Grids.
       '';
     homepage = http://simgrid.gforge.inria.fr/;
-    maintainers = with maitainers; [ ];
+    maintainers = with maitainers; [ mickours ];
     platforms = platforms.x86_64;
     license = licenses.lgpl2Plus;
   };
