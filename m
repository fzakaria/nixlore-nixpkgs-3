From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libretranslate: 1.10.0 -> 1.11.0
Date: Tue, 15 Dec 2026 02:16:32 +0000
Message-ID: <602608.patch.8f121ae16caf@nixpkgs.nixlore.dev>
In-Reply-To: <602608@nixpkgs.nixlore.dev>
References: <602608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602608/commits/8f121ae16cafa174ca3a7a9a3166427cd47232e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libretranslate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libretranslate/default.nix b/pkgs/development/python-modules/libretranslate/default.nix
index 7e8f9af5e80a..67b966faba90 100644
--- a/pkgs/development/python-modules/libretranslate/default.nix
+++ b/pkgs/development/python-modules/libretranslate/default.nix
@@ -39,14 +39,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "libretranslate";
-  version = "1.10.0";
+  version = "1.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LibreTranslate";
     repo = "LibreTranslate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZW1nzMb3jCS/XZu4ik93sUglNsJuwKde+RIiQSvnZh8=";
+    hash = "sha256-HJzHGMCF1dD5uY+GiZJWPNvfNAMx087uzOGaAhDg2Zk=";
   };
 
   build-system = [
