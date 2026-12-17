From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.my-pv: 0.0.17 -> 0.0.18
Date: Thu, 17 Dec 2026 09:16:30 +0000
Message-ID: <603600.patch.68543858cd51@nixpkgs.nixlore.dev>
In-Reply-To: <603600@nixpkgs.nixlore.dev>
References: <603600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603600/commits/68543858cd5178656eadce3bc50cab37bcef6878
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/my-pv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/my-pv/default.nix b/pkgs/development/python-modules/my-pv/default.nix
index 7f2ac4e871be..22eb6f753e81 100644
--- a/pkgs/development/python-modules/my-pv/default.nix
+++ b/pkgs/development/python-modules/my-pv/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "my-pv";
-  version = "0.0.17";
+  version = "0.0.18";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "my-PV";
     repo = "py-mypv";
     tag = finalAttrs.version;
-    hash = "sha256-zpzVJRzmNkloY+ZVnaTWMruTJrK7ScdYObfdg7Uh/TQ=";
+    hash = "sha256-gnEnF5escpUfeCPEAA3P76oJoMNunmIshFZER01KU2M=";
   };
 
   postPatch = ''
