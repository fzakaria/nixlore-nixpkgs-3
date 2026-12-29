From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faugus-launcher: 2.7.2 -> 2.7.3
Date: Tue, 29 Dec 2026 16:52:49 +0000
Message-ID: <609011.patch.f6e90d398dc0@nixpkgs.nixlore.dev>
In-Reply-To: <609011@nixpkgs.nixlore.dev>
References: <609011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609011/commits/f6e90d398dc0c96ba452edf8263c2bd98337110e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Faugus/faugus-launcher/compare/2.7.2...2.7.3

Changelog: https://github.com/Faugus/faugus-launcher/releases/tag/2.7.3
---
 pkgs/by-name/fa/faugus-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 64d7ed1e9c79..bb5d03c572d7 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -32,13 +32,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "faugus-launcher";
-  version = "2.7.2";
+  version = "2.7.3";
 
   src = fetchFromGitHub {
     owner = "Faugus";
     repo = "faugus-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-MbSrbjEH0dmp+b2Vp8LVmhijuvkcCTXcakp7I0izj14=";
+    hash = "sha256-CelBG0sQ99EDJvC9zy2mDoluDb/Ur0549jBopk3oJBY=";
   };
 
   postPatch = ''
