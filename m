From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curtail: 1.16.2 -> 1.17.0
Date: Thu, 17 Dec 2026 17:17:25 +0000
Message-ID: <603846.patch.4f30f157ed2a@nixpkgs.nixlore.dev>
In-Reply-To: <603846@nixpkgs.nixlore.dev>
References: <603846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603846/commits/4f30f157ed2a33b326136b548e0ff71bc0aea026
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Huluti/Curtail/releases/tag/1.17.0
---
 pkgs/by-name/cu/curtail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/curtail/package.nix b/pkgs/by-name/cu/curtail/package.nix
index 851567354f0b..14d502620d48 100644
--- a/pkgs/by-name/cu/curtail/package.nix
+++ b/pkgs/by-name/cu/curtail/package.nix
@@ -24,14 +24,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "curtail";
-  version = "1.16.2";
+  version = "1.17.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Huluti";
     repo = "Curtail";
     tag = finalAttrs.version;
-    hash = "sha256-Z4XY2/24FBdvPB3MeT7PPSXprf5HHlL1OdB6rknsL/w=";
+    hash = "sha256-eDgrgytsUXUra9p+aHYXq7qE45UUYiGb+FnX1qKY1Vo=";
   };
 
   nativeBuildInputs = [
