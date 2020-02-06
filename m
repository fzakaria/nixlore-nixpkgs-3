From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] pythonPackages.django_lts: init at django_2_2
Date: Thu, 06 Feb 2020 18:51:09 +0000
Message-ID: <79375.patch.ebb012450750@nixpkgs.nixlore.dev>
In-Reply-To: <79375@nixpkgs.nixlore.dev>
References: <79375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79375/commits/ebb01245075062f85ec0135acada93fc13e54b54
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9fe07ea40a04..8b660ce98c0c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3216,6 +3216,8 @@ in {
 
   django = self.django_1_11;
 
+  django_lts = self.django_2_2;
+
   django_1_11 = callPackage ../development/python-modules/django/1_11.nix {
     gdal = self.gdal;
   };
