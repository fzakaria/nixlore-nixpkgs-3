From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigwood: 1.2.0 -> 1.2.1
Date: Thu, 17 Dec 2026 14:51:07 +0000
Message-ID: <603804.patch.1d089a823d44@nixpkgs.nixlore.dev>
In-Reply-To: <603804@nixpkgs.nixlore.dev>
References: <603804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603804/commits/1d089a823d446a8f9f2f91f2842041ce1841282d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sigwood/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sigwood/package.nix b/pkgs/by-name/si/sigwood/package.nix
index 11c499885cc7..991bb9ec9f82 100644
--- a/pkgs/by-name/si/sigwood/package.nix
+++ b/pkgs/by-name/si/sigwood/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sigwood";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "helixmap";
     repo = "sigwood";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oNcrSXnDDs3NDXBxu8U93rdt8VXxYqwAXaq+6Ugr1cE=";
+    hash = "sha256-w4RuirBtgTqkX99KF6q2eT+rpwXQg4WySU7yxuDZE+E=";
   };
 
   pythonRelaxDeps = [ "pandas" ];
