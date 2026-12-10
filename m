From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.colcon-ros: init at 0.5.0
Date: Thu, 10 Dec 2026 14:44:42 +0000
Message-ID: <600364.patch.47025be61b9e@nixpkgs.nixlore.dev>
In-Reply-To: <600364@nixpkgs.nixlore.dev>
References: <600364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600364/commits/47025be61b9eec16f73b9599980a1c99a3390179
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colcon-ros/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/colcon-ros/default.nix b/pkgs/development/python-modules/colcon-ros/default.nix
index bc4a5f3342bc..e05c80699a12 100644
--- a/pkgs/development/python-modules/colcon-ros/default.nix
+++ b/pkgs/development/python-modules/colcon-ros/default.nix
@@ -2,8 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
   # build-system
   setuptools,
+
   # dependencies
   catkin-pkg,
   colcon,
@@ -11,6 +13,7 @@
   colcon-pkg-config,
   colcon-python-setup-py,
   colcon-recursive-crawl,
+
   # tests
   pytestCheckHook,
   pytest-cov-stub,
