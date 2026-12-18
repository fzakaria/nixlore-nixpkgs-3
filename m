From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcgnomes: 3.103.4 -> 3.106.0
Date: Fri, 18 Dec 2026 19:00:18 +0000
Message-ID: <604351.patch.b2fbe3982ce3@nixpkgs.nixlore.dev>
In-Reply-To: <604351@nixpkgs.nixlore.dev>
References: <604351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604351/commits/b2fbe3982ce374c0cbad841d19dfe1c7341ead79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mhcgnomes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcgnomes/default.nix b/pkgs/development/python-modules/mhcgnomes/default.nix
index 9ad26ad1a45a..f971aaf62095 100644
--- a/pkgs/development/python-modules/mhcgnomes/default.nix
+++ b/pkgs/development/python-modules/mhcgnomes/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcgnomes";
-  version = "3.103.4";
+  version = "3.106.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pirl-unc";
     repo = "mhcgnomes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2Ou04sAVMnANbJQN019+2Ku8veoTqoi+Ilv+i1dKuFo=";
+    hash = "sha256-qMTh2IkoEux94MC1D7zZU0AUzxL5knB61PtbZUhY1mo=";
   };
 
   build-system = [
