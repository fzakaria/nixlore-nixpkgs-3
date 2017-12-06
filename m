From: "Maik Figura" <maik@maikfigura.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python: Remove slipped in references
Date: Wed, 06 Dec 2017 20:24:17 +0000
Message-ID: <32392.patch.cfdc653cc69a@nixpkgs.nixlore.dev>
In-Reply-To: <32392@nixpkgs.nixlore.dev>
References: <32392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32392/commits/cfdc653cc69a06eee3a02cd13ba36357ad64f376
X-GitHub-Login: maiksensi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cccb24cb3d0d..30909531e0e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -230,8 +230,6 @@ in {
 
   intelhex = callPackage ../development/python-modules/intelhex { };
 
-  lmtpd = callPackage ../development/python-modules/lmtpd { };
-
   mpi4py = callPackage ../development/python-modules/mpi4py {
     mpi = pkgs.openmpi;
   };
@@ -346,8 +344,6 @@ in {
 
   rhpl = disabledIf isPy3k (callPackage ../development/python-modules/rhpl {});
 
-  salmon = callPackage ../development/python-modules/salmon { };
-
   simpleeval = callPackage ../development/python-modules/simpleeval { };
 
   sip = callPackage ../development/python-modules/sip { };
