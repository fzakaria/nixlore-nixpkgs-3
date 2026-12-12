From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.nexusformat: 2.2.0 -> 2.2.1
Date: Sat, 12 Dec 2026 15:20:40 +0000
Message-ID: <601400.patch.b5dbc6d5e884@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/b5dbc6d5e884b61bc0e4d3dd62b6258973728015
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nexusformat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nexusformat/default.nix b/pkgs/development/python-modules/nexusformat/default.nix
index b128f3a39859..60a8885df23d 100644
--- a/pkgs/development/python-modules/nexusformat/default.nix
+++ b/pkgs/development/python-modules/nexusformat/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nexusformat";
-  version = "2.2.0";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     tag = "v${finalAttrs.version}";
     owner = "nexpy";
     repo = "nexusformat";
-    hash = "sha256-xMOpzBVYFFkRk29J/OixbexARL2TZ1QSETpLxRubQCQ=";
+    hash = "sha256-BSAtkX0rGWwzMVce0DVDelsgrGOy168rXGsgeij4DbA=";
   };
 
   build-system = [
