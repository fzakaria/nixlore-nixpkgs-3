From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-dumper: 1.0.9 -> 1.0.11
Date: Tue, 15 Dec 2026 05:06:55 +0000
Message-ID: <602634.patch.59b84cbe261c@nixpkgs.nixlore.dev>
In-Reply-To: <602634@nixpkgs.nixlore.dev>
References: <602634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602634/commits/59b84cbe261c5ea6f5fb32cf02e3fcc990c6e851
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-dumper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-dumper/package.nix b/pkgs/by-name/gi/git-dumper/package.nix
index 99457f84f859..3dcbf0fb2a7f 100644
--- a/pkgs/by-name/gi/git-dumper/package.nix
+++ b/pkgs/by-name/gi/git-dumper/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "git-dumper";
-  version = "1.0.9";
+  version = "1.0.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arthaud";
     repo = "git-dumper";
     tag = finalAttrs.version;
-    hash = "sha256-VFWYoXCZ+ec5StKW0cZ6Jj2zcxdeneyvjUB2L8Iy/Q4=";
+    hash = "sha256-MVNIHwCDQe3GSitOfYmQ63FiQldjZ0/JgG2Ka/43H2s=";
   };
 
   build-system = [
