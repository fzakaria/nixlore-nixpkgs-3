From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-constraint2: 2.5.0 -> 2.9.0
Date: Wed, 30 Dec 2026 23:40:33 +0000
Message-ID: <609619.patch.0ad04e5bbd2f@nixpkgs.nixlore.dev>
In-Reply-To: <609619@nixpkgs.nixlore.dev>
References: <609619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609619/commits/0ad04e5bbd2f677004fe06486f432e9b9c0fd562
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-constraint2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-constraint2/default.nix b/pkgs/development/python-modules/python-constraint2/default.nix
index 07e5399f5a7f..2fc452def4d6 100644
--- a/pkgs/development/python-modules/python-constraint2/default.nix
+++ b/pkgs/development/python-modules/python-constraint2/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-constraint2";
-  version = "2.5.0";
+  version = "2.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-constraint";
     repo = "python-constraint";
     tag = finalAttrs.version;
-    hash = "sha256-VTecK82VSDoUOkPnuC+PnQYPjPBsaPeWCqm2st6Wwvg=";
+    hash = "sha256-80JuNLTsdcuKWeObwQwyjHiNz+WEz+PkEYQxXEU0Qgo=";
   };
 
   build-system = [
