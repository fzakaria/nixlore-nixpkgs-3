From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-box: 8.1.0 -> 8.3.0
Date: Thu, 31 Dec 2026 08:34:29 +0000
Message-ID: <609745.patch.3fda93f4b801@nixpkgs.nixlore.dev>
In-Reply-To: <609745@nixpkgs.nixlore.dev>
References: <609745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609745/commits/3fda93f4b80114b706794dbbb82cf82b363aee85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-box/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-box/default.nix b/pkgs/development/python-modules/python-box/default.nix
index 6f10c0c46cd9..61b023f966a8 100644
--- a/pkgs/development/python-modules/python-box/default.nix
+++ b/pkgs/development/python-modules/python-box/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-box";
-  version = "8.1.0";
+  version = "8.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cdgriffith";
     repo = "Box";
     tag = finalAttrs.version;
-    hash = "sha256-MQB1dM1pVTcchwEtaNo4acGRQN8P1y5ZLa5hvWPcZ1Q=";
+    hash = "sha256-DKrOpYWrsdIX+sD6X8VEVf6qE03+3vI2FsU7VG7rqXU=";
   };
 
   build-system = [
