From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypinyin: 0.55.0 -> 0.56.0
Date: Mon, 28 Dec 2026 11:51:09 +0000
Message-ID: <608435.patch.6e0dc0f75bba@nixpkgs.nixlore.dev>
In-Reply-To: <608435@nixpkgs.nixlore.dev>
References: <608435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608435/commits/6e0dc0f75bba618166673d9f6e44de7be9a93806
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypinyin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypinyin/default.nix b/pkgs/development/python-modules/pypinyin/default.nix
index 5c5069290f88..1a0f30e4e2d3 100644
--- a/pkgs/development/python-modules/pypinyin/default.nix
+++ b/pkgs/development/python-modules/pypinyin/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pypinyin";
-  version = "0.55.0";
+  version = "0.56.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "mozillazg";
     repo = "python-pinyin";
     tag = "v${version}";
-    hash = "sha256-Xd5dxEiaByjtZmlORyK4cBPfNyIcZwbF40SvEKZ24Ks=";
+    hash = "sha256-pqYjDKxmfILhWiz0HfmicDYelJMiEGIgPoLa76uLthI=";
   };
 
   nativeCheckInputs = [
