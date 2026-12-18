From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bytecode: 0.19.2 -> 0.19.3
Date: Fri, 18 Dec 2026 05:47:35 +0000
Message-ID: <604072.patch.ed9510f50b89@nixpkgs.nixlore.dev>
In-Reply-To: <604072@nixpkgs.nixlore.dev>
References: <604072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604072/commits/ed9510f50b892f52ec5159224ab4d4c6be8f0701
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bytecode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bytecode/default.nix b/pkgs/development/python-modules/bytecode/default.nix
index 869131a05c4a..0900a12a09b1 100644
--- a/pkgs/development/python-modules/bytecode/default.nix
+++ b/pkgs/development/python-modules/bytecode/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "bytecode";
-  version = "0.19.2";
+  version = "0.19.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MatthieuDartiailh";
     repo = "bytecode";
     tag = version;
-    hash = "sha256-UyIFc+bYjMuzRdgqhCKvLBj9ACLnrU4Neb5lVZfsl6g=";
+    hash = "sha256-ww0pRh+W94ZP5t0aqbjWeRtkh7EgDJxBqs+ghZA5GAo=";
   };
 
   build-system = [
