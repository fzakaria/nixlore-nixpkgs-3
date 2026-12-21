From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bosch-alarm-mode2: 0.4.12 -> 0.4.13
Date: Mon, 21 Dec 2026 02:34:20 +0000
Message-ID: <605321.patch.141f98f2888d@nixpkgs.nixlore.dev>
In-Reply-To: <605321@nixpkgs.nixlore.dev>
References: <605321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605321/commits/141f98f2888de72ca67db3ab8a9e6ae9fdde138b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bosch-alarm-mode2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bosch-alarm-mode2/default.nix b/pkgs/development/python-modules/bosch-alarm-mode2/default.nix
index 2f122f6b268e..6a2eb98a8447 100644
--- a/pkgs/development/python-modules/bosch-alarm-mode2/default.nix
+++ b/pkgs/development/python-modules/bosch-alarm-mode2/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "bosch-alarm-mode2";
-  version = "0.4.12";
+  version = "0.4.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mag1024";
     repo = "bosch-alarm-mode2";
     tag = "v${version}";
-    hash = "sha256-EW34tetZZkvyWB1X++fHjgRsFNXwRfmIj+CBJvwOWXA=";
+    hash = "sha256-uo0P/0yjtPbVvUI+v0MKaKJFyimCacDMW/gvc/XfL4w=";
   };
 
   build-system = [
