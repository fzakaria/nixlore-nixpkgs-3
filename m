From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiosomecomfort: 0.0.39 -> 0.0.40
Date: Fri, 01 Jan 2027 00:35:38 +0000
Message-ID: <609994.patch.4d2bc8e6cb2c@nixpkgs.nixlore.dev>
In-Reply-To: <609994@nixpkgs.nixlore.dev>
References: <609994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609994/commits/4d2bc8e6cb2cb0b2df1d441d3c4534f573922eb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosomecomfort/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosomecomfort/default.nix b/pkgs/development/python-modules/aiosomecomfort/default.nix
index a7cb85209306..4853e6961345 100644
--- a/pkgs/development/python-modules/aiosomecomfort/default.nix
+++ b/pkgs/development/python-modules/aiosomecomfort/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "aiosomecomfort";
-  version = "0.0.39";
+  version = "0.0.40";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkmer";
     repo = "AIOSomecomfort";
     tag = version;
-    hash = "sha256-aWhXm5/St+Onm62gnFlgr2ajw0g/7NwfreJFiTBu2WE=";
+    hash = "sha256-UkfbBbob5/PfBoKQ/Ltzo1HXVU+foIu+kyBnRnRFsMA=";
   };
 
   build-system = [
