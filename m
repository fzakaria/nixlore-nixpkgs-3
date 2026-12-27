From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.flask-admin: pin to flit-core 3.x
Date: Sun, 27 Dec 2026 04:52:54 +0000
Message-ID: <607917.patch.18ceb49634cf@nixpkgs.nixlore.dev>
In-Reply-To: <607917@nixpkgs.nixlore.dev>
References: <607917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607917/commits/18ceb49634cf982b858f2b21050c56097abb7ed0
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-admin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
index ff78ed39121f..e6c8cfbd70b2 100644
--- a/pkgs/development/python-modules/flask-admin/default.nix
+++ b/pkgs/development/python-modules/flask-admin/default.nix
@@ -1,7 +1,7 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
+  flit-core_3,
   lib,
   # dependencies
   flask,
@@ -62,7 +62,7 @@ buildPythonPackage rec {
     hash = "sha256-Bxcj/BwEMd/Qzhs9cI2sAPzmQ0Ge/Gw2LztS7IrSCA4=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   dependencies = [
     flask
