From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.besen: 0.6.1 -> 0.9.0
Date: Sun, 18 Oct 2026 09:51:15 +0000
Message-ID: <575547.patch.eb16d82e0d7c@nixpkgs.nixlore.dev>
In-Reply-To: <575547@nixpkgs.nixlore.dev>
References: <575547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575547/commits/eb16d82e0d7c0441741a3c7c4bd70ef11e9c8c12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/besen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/besen/default.nix b/pkgs/development/python-modules/besen/default.nix
index 8dca4e4e7347..e4bbbbf28eed 100644
--- a/pkgs/development/python-modules/besen/default.nix
+++ b/pkgs/development/python-modules/besen/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "besen";
-  version = "0.6.1";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moryoav";
     repo = "py-besen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wj525BEtN/1nG7hKzGBQB1v+npgPg4FSTPvWNMN5mFw=";
+    hash = "sha256-Xt0AYD/YNPEWZNQKAJAFLYCgSoDuqYoHv6++BWEnJqk=";
   };
 
   build-system = [ setuptools ];
