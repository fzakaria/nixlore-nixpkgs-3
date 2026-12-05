From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bump-my-version: 1.8.7 -> 1.9.1
Date: Sat, 05 Dec 2026 11:09:34 +0000
Message-ID: <597888.patch.7a236c53962d@nixpkgs.nixlore.dev>
In-Reply-To: <597888@nixpkgs.nixlore.dev>
References: <597888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597888/commits/7a236c53962d6ea6930359b25b469ffb5b7c3fa1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bump-my-version/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bump-my-version/default.nix b/pkgs/development/python-modules/bump-my-version/default.nix
index 0413bd021f42..3867f65a0623 100644
--- a/pkgs/development/python-modules/bump-my-version/default.nix
+++ b/pkgs/development/python-modules/bump-my-version/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "bump-my-version";
-  version = "1.8.7";
+  version = "1.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "callowayproject";
     repo = "bump-my-version";
     tag = version;
-    hash = "sha256-UVOHtxtvgXZljHGDY6R9U+0Eol5TYY+9tCCc81Ut4Mg=";
+    hash = "sha256-bXeR7vnPjypU17PSoPu7GPTesJ1TYWfUKraNS0EkLVs=";
   };
 
   build-system = [
