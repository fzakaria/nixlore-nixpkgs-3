From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylamarzocco: 2.6.0 -> 2.6.1
Date: Wed, 16 Dec 2026 02:42:31 +0000
Message-ID: <603036.patch.c0e35f0420d7@nixpkgs.nixlore.dev>
In-Reply-To: <603036@nixpkgs.nixlore.dev>
References: <603036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603036/commits/c0e35f0420d7f0f1dc151cddfd46a71a21b06ead
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylamarzocco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylamarzocco/default.nix b/pkgs/development/python-modules/pylamarzocco/default.nix
index 45f1e7e0ad2b..d027bfe7df3e 100644
--- a/pkgs/development/python-modules/pylamarzocco/default.nix
+++ b/pkgs/development/python-modules/pylamarzocco/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylamarzocco";
-  version = "2.6.0";
+  version = "2.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zweckj";
     repo = "pylamarzocco";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y8IdKWw8R4+aD4PzjSx5ym71/zqL+Q6/g3FL85XgwbU=";
+    hash = "sha256-JgCH16mMpKlvjrHka2RQRMQcLBeauRTTyoKMUIp+ipU=";
   };
 
   build-system = [ setuptools ];
