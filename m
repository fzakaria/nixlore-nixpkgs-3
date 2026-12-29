From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faugus-launcher: 2.7.2 -> 2.7.4
Date: Tue, 29 Dec 2026 16:52:49 +0000
Message-ID: <609011.patch.1023e0fe0e0a@nixpkgs.nixlore.dev>
In-Reply-To: <609011@nixpkgs.nixlore.dev>
References: <609011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609011/commits/1023e0fe0e0ad5aa2571dd18d47ae4cef9284ad8
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Faugus/faugus-launcher/compare/2.7.2...2.7.4

Changelog: https://github.com/Faugus/faugus-launcher/releases/tag/2.7.4
---
 pkgs/by-name/fa/faugus-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 64d7ed1e9c79..023803298d73 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -32,13 +32,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "faugus-launcher";
-  version = "2.7.2";
+  version = "2.7.4";
 
   src = fetchFromGitHub {
     owner = "Faugus";
     repo = "faugus-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-MbSrbjEH0dmp+b2Vp8LVmhijuvkcCTXcakp7I0izj14=";
+    hash = "sha256-B9E0nfqtyJR6ZLbP2NkZmisaFdzd/22DTE0AbaCIOoM=";
   };
 
   postPatch = ''
