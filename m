From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bump-my-version: 1.8.7 -> 1.8.8
Date: Thu, 17 Dec 2026 12:46:03 +0000
Message-ID: <603754.patch.de7441a93143@nixpkgs.nixlore.dev>
In-Reply-To: <603754@nixpkgs.nixlore.dev>
References: <603754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603754/commits/de7441a93143c138fd50e7355e84587b16ddf03c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bump-my-version/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bump-my-version/default.nix b/pkgs/development/python-modules/bump-my-version/default.nix
index 0413bd021f42..5ed55bcb8594 100644
--- a/pkgs/development/python-modules/bump-my-version/default.nix
+++ b/pkgs/development/python-modules/bump-my-version/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "bump-my-version";
-  version = "1.8.7";
+  version = "1.8.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "callowayproject";
     repo = "bump-my-version";
     tag = version;
-    hash = "sha256-UVOHtxtvgXZljHGDY6R9U+0Eol5TYY+9tCCc81Ut4Mg=";
+    hash = "sha256-/o/VCSNAce5kvyincFVKPIU2tnzvPPubvcwGF5MGJEw=";
   };
 
   build-system = [
