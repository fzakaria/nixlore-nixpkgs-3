From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.alibabacloud-sas20181203: 12.4.0 -> 12.4.1
Date: Fri, 01 Jan 2027 23:56:56 +0000
Message-ID: <610364.patch.5aa2d5b3b942@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/5aa2d5b3b9421acf5e2b752618df7f164990699a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-sas20181203/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
index 943f5fff2375..f44954c0911d 100644
--- a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-sas20181203";
-  version = "12.4.0";
+  version = "12.4.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_sas20181203";
     inherit (finalAttrs) version;
-    hash = "sha256-XVFuGox5p6HXDrdQATRNfPj66q87idH6qCTqPeKCbxQ=";
+    hash = "sha256-l2G/N2W+i3+8lxw89zRQ2T/nETYLHHXO/oi8IGQS63E=";
   };
 
   build-system = [ setuptools ];
