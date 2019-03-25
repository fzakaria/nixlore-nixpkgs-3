From: "Aaron Bull Schaefer" <aaron@elasticdog.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible_2_6: 2.6.9 -> 2.6.15
Date: Mon, 25 Mar 2019 19:47:38 +0000
Message-ID: <58286.patch.da5f6e38600c@nixpkgs.nixlore.dev>
In-Reply-To: <58286@nixpkgs.nixlore.dev>
References: <58286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58286/commits/da5f6e38600c4aa377c86d66d1236cc3a639a5b1
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
index f9cc3fb4ebcb..ad13fb8e1361 100644
--- a/pkgs/tools/admin/ansible/default.nix
+++ b/pkgs/tools/admin/ansible/default.nix
@@ -7,11 +7,11 @@
 
   ansible_2_6 = with python3Packages; toPythonApplication (ansible.overridePythonAttrs(old: rec {
     pname = "ansible";
-    version = "2.6.9";
+    version = "2.6.15";
 
     src = fetchurl {
       url = "https://releases.ansible.com/ansible/${pname}-${version}.tar.gz";
-      sha256 = "12mysvdavkypgmyms1wjq2974lk97w893k23i6khigxrjj6r85z1";
+      sha256 = "1l4ji9sryfn0l651hy6cf5zqq8fpwi956c7qzjm4sihz5ps6wyhd";
     };
   }));
 
