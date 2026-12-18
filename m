From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: 3.6.1 -> 3.6.2
Date: Fri, 18 Dec 2026 01:15:47 +0000
Message-ID: <604019.patch.6d868ee48066@nixpkgs.nixlore.dev>
In-Reply-To: <604019@nixpkgs.nixlore.dev>
References: <604019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604019/commits/6d868ee48066933b0d127370795005e4a2d32760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/paperless-ngx/paperless-ngx/compare/v3.6.1...v3.6.2

Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.6.2
---
 pkgs/by-name/pa/paperless-ngx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 0cce51884d1f..12fff8f89a2f 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -59,14 +59,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "paperless-ngx";
-  version = "3.6.1";
+  version = "3.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paperless-ngx";
     repo = "paperless-ngx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2mSAyslUvXKHHLRF077abemIE6pY+fQZTM87y9ZlHAE=";
+    hash = "sha256-+buKT+L0P7Zdap/yIa6tw3KQKl7FuvnHdnhODlq5uRc=";
   };
 
   postPatch = ''
