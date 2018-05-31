From: "Assassinkin" <iuns@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackage.amazon_kclpy: fix licence name asl -> amazonsl
Date: Thu, 31 May 2018 11:24:34 +0000
Message-ID: <41310.patch.fdec3e7dce42@nixpkgs.nixlore.dev>
In-Reply-To: <41310@nixpkgs.nixlore.dev>
References: <41310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41310/commits/fdec3e7dce4213c812ea1985965df4d9303dfcf0
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amazon_kclpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/amazon_kclpy/default.nix b/pkgs/development/python-modules/amazon_kclpy/default.nix
index f0ee7dd241be..a405b575b253 100644
--- a/pkgs/development/python-modules/amazon_kclpy/default.nix
+++ b/pkgs/development/python-modules/amazon_kclpy/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   meta = with stdenv.lib; {
     description = "Amazon Kinesis Client Library for Python";
     homepage = https://github.com/awslabs/amazon-kinesis-client-python;
-    license = licenses.asl;
+    license = licenses.amazonsl;
     maintainers = with maintainers; [ psyanticy ];
   };
 }
