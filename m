From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s-tui: 1.5.0 -> 1.5.1
Date: Wed, 23 Dec 2026 15:09:32 +0000
Message-ID: <606509.patch.38dd65d3a30b@nixpkgs.nixlore.dev>
In-Reply-To: <606509@nixpkgs.nixlore.dev>
References: <606509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606509/commits/38dd65d3a30baa74239284420202c8b809e1b658
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s-/s-tui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s-/s-tui/package.nix b/pkgs/by-name/s-/s-tui/package.nix
index 24418a55d316..6e3ea6656b45 100644
--- a/pkgs/by-name/s-/s-tui/package.nix
+++ b/pkgs/by-name/s-/s-tui/package.nix
@@ -11,7 +11,7 @@
 
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "s-tui";
-  version = "1.5.0";
+  version = "1.5.1";
   pyproject = true;
 
   build-system = with python3Packages; [ setuptools ];
@@ -20,7 +20,7 @@ python3Packages.buildPythonPackage (finalAttrs: {
     owner = "amanusk";
     repo = "s-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mxYnmGPW6kPmhROda2k7L9oGt05tPdIPeX6JYeDjKJs=";
+    hash = "sha256-HSt8/jLP8T2fRJt+FSnmudly4JC2v2TgJ3l3PJWuczw=";
   };
 
   dependencies = [
