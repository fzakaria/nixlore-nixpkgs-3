From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zotero: 11.0.0 -> 11.0.1
Date: Tue, 29 Dec 2026 23:51:20 +0000
Message-ID: <609202.patch.7d9b1e625d86@nixpkgs.nixlore.dev>
In-Reply-To: <609202@nixpkgs.nixlore.dev>
References: <609202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609202/commits/7d9b1e625d86bc79b174f1a9619918a24e472d3e
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 5017efe5df1f..1f5d2ee1dd58 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -42,14 +42,14 @@ let
   };
 
   pname = "zotero";
-  version = "11.0.0";
+  version = "11.0.1";
 
   src = fetchFromGitHub {
     owner = "zotero";
     repo = "zotero";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-3ymKPeW+X8qRPk+o5Kv6f9zj1e1A9JYxR3f+W2BHz9Y=";
+    hash = "sha256-OMW8UyMlAR67ZPNZQqi/A69pMgzsKqvYnTNCGJKBOfo=";
   };
 
   pdf-js = buildNpmPackage {
