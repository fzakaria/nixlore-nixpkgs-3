From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] esphome: 2026.12.1 -> 2026.12.2
Date: Thu, 24 Dec 2026 00:13:23 +0000
Message-ID: <606713.patch.924570c79fe0@nixpkgs.nixlore.dev>
In-Reply-To: <606713@nixpkgs.nixlore.dev>
References: <606713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606713/commits/924570c79fe05b4bbb23703a4d7c669c8f15d1a5
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/esphome/esphome/releases/tag/2026.12.2
---
 pkgs/by-name/es/esphome/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index c3d41c2fccd8..663e36a52a61 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -21,14 +21,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "esphome";
-  version = "2026.12.1";
+  version = "2026.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "esphome";
     tag = finalAttrs.version;
-    hash = "sha256-lCM/ENlw7ti8j0NgpowTOXdKS6liehWdOk6tz24F6UQ=";
+    hash = "sha256-TqDIf6k67a+pLG49af43Vsdskszh88I0m9yTcVBQYTs=";
   };
 
   patches = [
