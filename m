From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.alibabacloud-ecs20140526: 7.12.1 -> 7.13.3
Date: Fri, 01 Jan 2027 23:12:13 +0000
Message-ID: <610349.patch.23d977379779@nixpkgs.nixlore.dev>
In-Reply-To: <610349@nixpkgs.nixlore.dev>
References: <610349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610349/commits/23d977379779ea9e3c3f7ee8dac75b2d31875e6e
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-ecs20140526/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
index 5b18379dfaca..26f03dce8056 100644
--- a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-ecs20140526";
-  version = "7.12.1";
+  version = "7.13.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_ecs20140526";
     inherit (finalAttrs) version;
-    hash = "sha256-gzdcz63ZbKf9Pl4s7xINBbjISF+RjSd0BtpfUaNuli4=";
+    hash = "sha256-52otimby9EkJDvwIW/Ns0xY46ay7+jPOIpCM9u/9q04=";
   };
 
   build-system = [ setuptools ];
