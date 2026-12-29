From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.my-pv: 0.0.18 -> 0.0.21
Date: Tue, 29 Dec 2026 15:41:40 +0000
Message-ID: <608977.patch.1704c75785bd@nixpkgs.nixlore.dev>
In-Reply-To: <608977@nixpkgs.nixlore.dev>
References: <608977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608977/commits/1704c75785bd269f8fbff6c1bba3fcf95f138943
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/my-pv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/my-pv/default.nix b/pkgs/development/python-modules/my-pv/default.nix
index 99ad3540032e..4b5dc0c3ea51 100644
--- a/pkgs/development/python-modules/my-pv/default.nix
+++ b/pkgs/development/python-modules/my-pv/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "my-pv";
-  version = "0.0.18";
+  version = "0.0.21";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "my-PV";
     repo = "py-mypv";
     tag = finalAttrs.version;
-    hash = "sha256-gnEnF5escpUfeCPEAA3P76oJoMNunmIshFZER01KU2M=";
+    hash = "sha256-WSzJ+PuHnQCqLnfawZByCg5YUa08rn8HvW6Pyvt9PM8=";
   };
 
   pythonRelaxBuildSystem = [ "hatchling" ];
