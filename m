From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lue: 0.5.0 -> 0.6.0
Date: Mon, 21 Dec 2026 00:36:10 +0000
Message-ID: <605278.patch.bd6eecd6bb7a@nixpkgs.nixlore.dev>
In-Reply-To: <605278@nixpkgs.nixlore.dev>
References: <605278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605278/commits/bd6eecd6bb7ac3c72f9307c9581dc5edbeade2ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lue/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lue/package.nix b/pkgs/by-name/lu/lue/package.nix
index 529ced90b6b5..1855249d7b09 100644
--- a/pkgs/by-name/lu/lue/package.nix
+++ b/pkgs/by-name/lu/lue/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "lue";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paulilaaso";
     repo = "lue";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tscMjgJ1YxJ96BMGbxlsa12bXJtFRTAjyxsFuvNkzYI=";
+    hash = "sha256-V5LbCWa1EJdEWAY6yOuSti3H2cIpIoRF207KdSjlwpc=";
   };
 
   build-system = with python3.pkgs; [
