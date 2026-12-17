From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dm-control: 1.0.53 -> 1.0.54
Date: Thu, 17 Dec 2026 08:46:40 +0000
Message-ID: <603588.patch.f41dc5a89521@nixpkgs.nixlore.dev>
In-Reply-To: <603588@nixpkgs.nixlore.dev>
References: <603588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603588/commits/f41dc5a89521da7a043c7cd38fd38220319f139f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/google-deepmind/dm_control/compare/1.0.53...1.0.54

Changelog: https://github.com/google-deepmind/dm_control/releases/tag/1.0.54
---
 pkgs/development/python-modules/dm-control/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dm-control/default.nix b/pkgs/development/python-modules/dm-control/default.nix
index 96db9a3b6eb6..b8d980b80ffb 100644
--- a/pkgs/development/python-modules/dm-control/default.nix
+++ b/pkgs/development/python-modules/dm-control/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dm-control";
-  version = "1.0.53";
+  version = "1.0.54";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google-deepmind";
     repo = "dm_control";
     tag = finalAttrs.version;
-    hash = "sha256-tr+TNMqMLN15ojtY3xML5yKB6BO28kPVssUV0OsITCc=";
+    hash = "sha256-/5khZyqkfFz0kW8i+ePvJSrrLypzsFL+Nj2/JgSC+h4=";
   };
 
   build-system = [
