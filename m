From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr: 3.5.4 -> 3.5.5
Date: Mon, 21 Dec 2026 19:24:19 +0000
Message-ID: <605662.patch.97f843faee4e@nixpkgs.nixlore.dev>
In-Reply-To: <605662@nixpkgs.nixlore.dev>
References: <605662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605662/commits/97f843faee4efa4f49042ff9c44124f416348df2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1198add6f061e666c13ecc0ab8412ad3a5fc548c)
---
 pkgs/by-name/op/openexr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openexr/package.nix b/pkgs/by-name/op/openexr/package.nix
index 3416c6132f36..424cf3f18812 100644
--- a/pkgs/by-name/op/openexr/package.nix
+++ b/pkgs/by-name/op/openexr/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openexr";
-  version = "3.5.4";
+  version = "3.5.5";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openexr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IUo2VLBlAiOvUyz+KJ/PBOIhJ7nOv9EwmuGgDF+G8os=";
+    hash = "sha256-ptr0exmyn6HIVEt2WhAboHpq+EdxuLy8FrsavNKlO3A=";
   };
 
   outputs = [
