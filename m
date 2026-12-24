From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pkg-about: 2.4.4 -> 2.5.2
Date: Thu, 24 Dec 2026 13:20:51 +0000
Message-ID: <606914.patch.5f3a5cb4a933@nixpkgs.nixlore.dev>
In-Reply-To: <606914@nixpkgs.nixlore.dev>
References: <606914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606914/commits/5f3a5cb4a9338504079b86889e57060471f071f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pkg-about/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pkg-about/default.nix b/pkgs/development/python-modules/pkg-about/default.nix
index f25a0fb45ec7..5bd962c1a833 100644
--- a/pkgs/development/python-modules/pkg-about/default.nix
+++ b/pkgs/development/python-modules/pkg-about/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "pkg-about";
-  version = "2.4.4";
+  version = "2.5.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pkg_about";
     inherit version;
-    hash = "sha256-tURSRw79LnIOWij+JzDLLjKNPts9gcXdN4tQ9u/gbuQ=";
+    hash = "sha256-fAIeOGKHbqeGJLu+cW4oCIBPDgpJy5lXC3D4Kbw7Ia0=";
   };
 
   # Unnecessarily requires the newest versions available for these
