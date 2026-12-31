From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] robotframework-robocop: 9.5.1 -> 9.6.0
Date: Thu, 31 Dec 2026 11:36:03 +0000
Message-ID: <609793.patch.222117bdc342@nixpkgs.nixlore.dev>
In-Reply-To: <609793@nixpkgs.nixlore.dev>
References: <609793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609793/commits/222117bdc3426bc23fcb13de2b3fd9d31b948d8f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/MarketSquare/robotframework-robocop/releases/tag/v9.6.0

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 527da34af283e2425ecbabce34e1e0b55b2b784c)
---
 pkgs/by-name/ro/robotframework-robocop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/robotframework-robocop/package.nix b/pkgs/by-name/ro/robotframework-robocop/package.nix
index 2d2d07c894c4..c183ed647d52 100644
--- a/pkgs/by-name/ro/robotframework-robocop/package.nix
+++ b/pkgs/by-name/ro/robotframework-robocop/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "robotframework-robocop";
-  version = "9.5.1";
+  version = "9.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MarketSquare";
     repo = "robotframework-robocop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kBxwTmH+xoBpRkLs0aECcXHsO1XHYaKhFVW5vi8ooeE=";
+    hash = "sha256-MIqGglb/S/FO+eSCfe6SUj+DFUlBchZCyAI2Q/qEerE=";
   };
 
   build-system = with python3.pkgs; [ hatchling ];
