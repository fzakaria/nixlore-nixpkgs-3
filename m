From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.moto: fix description
Date: Thu, 25 Jul 2019 09:10:19 +0000
Message-ID: <65365.patch.e557e7a12ae2@nixpkgs.nixlore.dev>
In-Reply-To: <65365@nixpkgs.nixlore.dev>
References: <65365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65365/commits/e557e7a12ae21e403c419a548be91fc0f5f0ceae
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moto/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
index f331b2113233..04381d73834f 100644
--- a/pkgs/development/python-modules/moto/default.nix
+++ b/pkgs/development/python-modules/moto/default.nix
@@ -70,7 +70,7 @@ buildPythonPackage rec {
                   -e test_decorator_start_and_stop'';
 
   meta = with lib; {
-    description = "This project extends the Application Insights API surface to support Python";
+    description = "Allows your tests to easily mock out AWS Services";
     homepage = https://github.com/spulec/moto;
     license = licenses.asl20;
     maintainers = [ ];
