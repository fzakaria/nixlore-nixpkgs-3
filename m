From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] credsweeper: 1.21.2 -> 1.21.3
Date: Thu, 31 Dec 2026 01:59:05 +0000
Message-ID: <609680.patch.1fd57051d033@nixpkgs.nixlore.dev>
In-Reply-To: <609680@nixpkgs.nixlore.dev>
References: <609680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609680/commits/1fd57051d03361b083bf601474321d1a6a74a6ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/credsweeper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index 11c440fefb09..88521f1c3d20 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.21.2";
+  version = "1.21.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vb1pHCPhaOsaF6o9LDO5Ng+11XqEFaFVLa9LsbrOacI=";
+    hash = "sha256-AKxKD0sBaUfoIOkk4FFZQ+oYfAnIqQDqxPzYbyU76Gg=";
   };
 
   build-system = [ hatchling ];
