From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.alibabacloud-ecs20140526: 7.12.0 -> 7.12.1
Date: Thu, 17 Dec 2026 08:16:10 +0000
Message-ID: <603568.patch.bf97994a4982@nixpkgs.nixlore.dev>
In-Reply-To: <603568@nixpkgs.nixlore.dev>
References: <603568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603568/commits/bf97994a49829a1d837f3621e447d6be374e3881
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-ecs20140526/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
index 07ed21f93f66..5b18379dfaca 100644
--- a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-ecs20140526";
-  version = "7.12.0";
+  version = "7.12.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_ecs20140526";
     inherit (finalAttrs) version;
-    hash = "sha256-g5uAOjabpi1yfKD9yMyxpT4aJga0MREgqi8yxgPSY9w=";
+    hash = "sha256-gzdcz63ZbKf9Pl4s7xINBbjISF+RjSd0BtpfUaNuli4=";
   };
 
   build-system = [ setuptools ];
