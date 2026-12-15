From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-dumper: 1.0.9 -> 1.0.10
Date: Tue, 15 Dec 2026 05:06:55 +0000
Message-ID: <602634.patch.2c14ebae6c6b@nixpkgs.nixlore.dev>
In-Reply-To: <602634@nixpkgs.nixlore.dev>
References: <602634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602634/commits/2c14ebae6c6b77abacdd760079dc1b44bcef2c27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-dumper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-dumper/package.nix b/pkgs/by-name/gi/git-dumper/package.nix
index 99457f84f859..5e6322a36c4a 100644
--- a/pkgs/by-name/gi/git-dumper/package.nix
+++ b/pkgs/by-name/gi/git-dumper/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "git-dumper";
-  version = "1.0.9";
+  version = "1.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arthaud";
     repo = "git-dumper";
     tag = finalAttrs.version;
-    hash = "sha256-VFWYoXCZ+ec5StKW0cZ6Jj2zcxdeneyvjUB2L8Iy/Q4=";
+    hash = "sha256-HcDvTicoworP7EUDmtQsS09Lfj6v1OBbZoDO76mmURM=";
   };
 
   build-system = [
