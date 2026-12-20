From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arcam-fmj: 3.2.0 -> 3.3.0
Date: Sun, 20 Dec 2026 06:20:22 +0000
Message-ID: <604951.patch.0fe9ad6b3ab3@nixpkgs.nixlore.dev>
In-Reply-To: <604951@nixpkgs.nixlore.dev>
References: <604951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604951/commits/0fe9ad6b3ab3636165387fa3d5e52c96756817b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arcam-fmj/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arcam-fmj/default.nix b/pkgs/development/python-modules/arcam-fmj/default.nix
index 47f342115e2d..24255de25dc2 100644
--- a/pkgs/development/python-modules/arcam-fmj/default.nix
+++ b/pkgs/development/python-modules/arcam-fmj/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arcam-fmj";
-  version = "3.2.0";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elupus";
     repo = "arcam_fmj";
     tag = finalAttrs.version;
-    hash = "sha256-joEgIGIT9IFbSJCLyJkdS3tMrxETvQDie3/w0ILZdAA=";
+    hash = "sha256-1dYTq8RMt1KqaQN5lUcWH4jYuFxhhoVx4Q1lBq7k22E=";
   };
 
   build-system = [
