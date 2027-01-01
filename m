From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] robotframework-robocop: 9.6.0 -> 9.6.1
Date: Fri, 01 Jan 2027 22:41:58 +0000
Message-ID: <610336.patch.9d4eab45bf6e@nixpkgs.nixlore.dev>
In-Reply-To: <610336@nixpkgs.nixlore.dev>
References: <610336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610336/commits/9d4eab45bf6e2bd5925386b9fd071aacb648adcd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/MarketSquare/robotframework-robocop/releases/tag/v9.6.1

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit cc8d1bc7093c7a8389ac4e5e448e732a6fe540c2)
---
 pkgs/by-name/ro/robotframework-robocop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/robotframework-robocop/package.nix b/pkgs/by-name/ro/robotframework-robocop/package.nix
index c183ed647d52..79e8937de342 100644
--- a/pkgs/by-name/ro/robotframework-robocop/package.nix
+++ b/pkgs/by-name/ro/robotframework-robocop/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "robotframework-robocop";
-  version = "9.6.0";
+  version = "9.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MarketSquare";
     repo = "robotframework-robocop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MIqGglb/S/FO+eSCfe6SUj+DFUlBchZCyAI2Q/qEerE=";
+    hash = "sha256-u5KXSThEHmgpAD8pxiiwhKLxNwBd+OoU6cYafKaYf5g=";
   };
 
   build-system = with python3.pkgs; [ hatchling ];
