From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.alibabacloud-sas20181203: 12.3.4 -> 12.4.0
Date: Tue, 29 Dec 2026 22:06:55 +0000
Message-ID: <609157.patch.9f6f5ba18208@nixpkgs.nixlore.dev>
In-Reply-To: <609157@nixpkgs.nixlore.dev>
References: <609157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609157/commits/9f6f5ba182084fa8d688e721f12e9c86d3632cbf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-sas20181203/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
index 29b8d21a1153..943f5fff2375 100644
--- a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-sas20181203";
-  version = "12.3.4";
+  version = "12.4.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_sas20181203";
     inherit (finalAttrs) version;
-    hash = "sha256-STs3ofrdHsrhJx10CqfYhTQnmJtHyd73o1pkUNif4/g=";
+    hash = "sha256-XVFuGox5p6HXDrdQATRNfPj66q87idH6qCTqPeKCbxQ=";
   };
 
   build-system = [ setuptools ];
