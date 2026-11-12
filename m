From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sabctools: 9.7.2 -> 10.5.0
Date: Thu, 12 Nov 2026 09:46:08 +0000
Message-ID: <587095.patch.949a1fdb663c@nixpkgs.nixlore.dev>
In-Reply-To: <587095@nixpkgs.nixlore.dev>
References: <587095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587095/commits/949a1fdb663c91cae96a8d01520f921e4c771dbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sabctools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sabctools/default.nix b/pkgs/development/python-modules/sabctools/default.nix
index 067ff98b6e67..819ea49d9aed 100644
--- a/pkgs/development/python-modules/sabctools/default.nix
+++ b/pkgs/development/python-modules/sabctools/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "sabctools";
-  version = "9.7.2";
+  version = "10.5.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-vAxV9WipR6n8oQp4XPwIZ+2vUlZbGzZTKal3aZYpz0s=";
+    hash = "sha256-9j0+kY8Quz+4A+e4naw+Srh+KNbVGid4hrCov8M/msE=";
   };
 
   build-system = [
