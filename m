From: "Kirill" <elephanttalk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Change required documentation theme to sphinx_guzzle_theme from #30334
Date: Tue, 10 Oct 2017 15:48:58 +0000
Message-ID: <30287.patch.a63ebf6a77ec@nixpkgs.nixlore.dev>
In-Reply-To: <30287@nixpkgs.nixlore.dev>
References: <30287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30287/commits/a63ebf6a77eca738e9f4ec89ce4a01d9d586dfb2
X-GitHub-Login: indiscipline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/borg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/borg/default.nix b/pkgs/tools/backup/borg/default.nix
index 4368218ae7be..4ff61d1ac954 100644
--- a/pkgs/tools/backup/borg/default.nix
+++ b/pkgs/tools/backup/borg/default.nix
@@ -13,7 +13,7 @@ python3Packages.buildPythonApplication rec {
 
   nativeBuildInputs = with python3Packages; [
     # For building documentation:
-    sphinx sphinx_rtd_theme
+    sphinx guzzle_sphinx_theme
   ];
   buildInputs = [
     acl lz4 openssl python3Packages.setuptools_scm
