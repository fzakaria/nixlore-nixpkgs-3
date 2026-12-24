From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nomadnet: 1.5.1 -> 1.5.2
Date: Thu, 24 Dec 2026 17:54:26 +0000
Message-ID: <606984.patch.baca81a573a5@nixpkgs.nixlore.dev>
In-Reply-To: <606984@nixpkgs.nixlore.dev>
References: <606984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606984/commits/baca81a573a56d6c59514e22eae4dbb2624747d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nomadnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nomadnet/default.nix b/pkgs/development/python-modules/nomadnet/default.nix
index 07a8c6388506..dddb0721c62a 100644
--- a/pkgs/development/python-modules/nomadnet/default.nix
+++ b/pkgs/development/python-modules/nomadnet/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nomadnet";
-  version = "1.5.1";
+  version = "1.5.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version pname;
-    hash = "sha256-/DQN4PFLMT6/6B8HrByDaoQHd2Ywi3Py3zWBNLcd7tY=";
+    hash = "sha256-Ac3QnW22G9AQMmN2R/JSdiy3s18CloLo8KptmHojy9A=";
   };
 
   build-system = [ setuptools ];
