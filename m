From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] curtail: 1.16.2 -> 1.17.0
Date: Thu, 24 Dec 2026 09:41:22 +0000
Message-ID: <606832.patch.a48bd2a63426@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/a48bd2a634265d47efe416784717e40e60709c44
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094122.4o_m_lAm6uPsy59-dQDE2E5GHu_BQRmkjBfMCnA6iEA@z>

changelog: https://github.com/Huluti/Curtail/releases/tag/1.17.0

diff: https://github.com/Huluti/Curtail/compare/1.16.2...1.17.0
(cherry picked from commit 3f41b4fcdfdfcefe496ee1ff7ea27e9fe7e6ff0e)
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
