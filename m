From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/65] pythonPackages.django_lts: init at django_2_2
Date: Sun, 09 Feb 2020 15:43:35 +0000
Message-ID: <79628.patch.17a0ec03cc0c@nixpkgs.nixlore.dev>
In-Reply-To: <79628@nixpkgs.nixlore.dev>
References: <79628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79628/commits/17a0ec03cc0c6d9f654ec1d61c0ec13543866271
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
