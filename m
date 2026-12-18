From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mizani: 0.14.6 -> 0.15.0a1
Date: Fri, 18 Dec 2026 14:02:30 +0000
Message-ID: <604221.patch.fd1ea8a5f6e6@nixpkgs.nixlore.dev>
In-Reply-To: <604221@nixpkgs.nixlore.dev>
References: <604221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604221/commits/fd1ea8a5f6e6c2e5c2cd62669d55b16acd8cd4ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mizani/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
index 577591f07d28..b507a0cf30b5 100644
--- a/pkgs/development/python-modules/mizani/default.nix
+++ b/pkgs/development/python-modules/mizani/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mizani";
-  version = "0.14.6";
+  version = "0.15.0a1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "has2k1";
     repo = "mizani";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YbBHgfcyyK5hCjeILgvl03+uWsOJwLF55UKecd8g4Y0=";
+    hash = "sha256-PqjyVahdkaNLOMyaYHjsVpg9xeA2nATROs9uo7mzZrI=";
   };
 
   build-system = [ setuptools-scm ];
