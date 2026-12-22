From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lavacli: 3.2.0 -> 3.4.0
Date: Tue, 22 Dec 2026 13:49:19 +0000
Message-ID: <605985.patch.94d1b43d4351@nixpkgs.nixlore.dev>
In-Reply-To: <605985@nixpkgs.nixlore.dev>
References: <605985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605985/commits/94d1b43d4351cc9603a288180c9ede2bdb626571
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lavacli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lavacli/package.nix b/pkgs/by-name/la/lavacli/package.nix
index ab5358fe9eaa..b936ae495d31 100644
--- a/pkgs/by-name/la/lavacli/package.nix
+++ b/pkgs/by-name/la/lavacli/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "lavacli";
-  version = "3.2.0";
+  version = "3.4.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "lava";
     repo = "lavacli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+H/IFNVExuRZzKqEV/roFGDczgHetNxjsXUzS9LCIIg=";
+    hash = "sha256-Be9OKNJqJDIWuq7SancU654vRUPF8lNjnBj+5C5GoGo=";
   };
 
   build-system = with python3Packages; [
