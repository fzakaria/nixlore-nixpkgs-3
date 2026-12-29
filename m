From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bump-my-version: 1.8.7 -> 1.9.1
Date: Tue, 29 Dec 2026 19:55:36 +0000
Message-ID: <609081.patch.72ff8a5fdd2b@nixpkgs.nixlore.dev>
In-Reply-To: <609081@nixpkgs.nixlore.dev>
References: <609081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609081/commits/72ff8a5fdd2baa3f6c5e607604680933c753b68d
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
