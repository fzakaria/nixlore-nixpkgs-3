From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages.sshfs: 2026.11.0 -> 2026.12.0
Date: Fri, 01 Jan 2027 23:23:13 +0000
Message-ID: <610352.patch.5d4eff0e07de@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/5d4eff0e07dea0f9544e155f3480f654f8940ded
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sshfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sshfs/default.nix b/pkgs/development/python-modules/sshfs/default.nix
index dec6b2add00e..f84ea7f1d33d 100644
--- a/pkgs/development/python-modules/sshfs/default.nix
+++ b/pkgs/development/python-modules/sshfs/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sshfs";
-  version = "2026.11.0";
+  version = "2026.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fsspec";
     repo = "sshfs";
     tag = finalAttrs.version;
-    hash = "sha256-nefQnDCfIExbb6nhgqj+StuxNXnMWzgT5H6yxRx5Vos=";
+    hash = "sha256-0TPGOgUJe9jK8A/PjwGVLnRSineZvrvUruJoCFZJ93c=";
   };
 
   build-system = [
