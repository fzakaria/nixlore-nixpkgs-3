From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deltachat-desktop: 2.69.1 -> 2.69.2
Date: Fri, 18 Dec 2026 06:40:56 +0000
Message-ID: <604078.patch.f225ca784925@nixpkgs.nixlore.dev>
In-Reply-To: <604078@nixpkgs.nixlore.dev>
References: <604078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604078/commits/f225ca784925b7d5e97f4f01ee735caa39ff32dd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deltachat/deltachat-desktop/compare/v2.69.1...v2.69.2

Changelog: https://github.com/deltachat/deltachat-desktop/blob/v2.69.2/CHANGELOG.md
---
 pkgs/by-name/de/deltachat-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
index 27cd327d8fd9..414d0e1d3841 100644
--- a/pkgs/by-name/de/deltachat-desktop/package.nix
+++ b/pkgs/by-name/de/deltachat-desktop/package.nix
@@ -38,14 +38,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "deltachat-desktop";
-  version = "2.69.1";
+  version = "2.69.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "deltachat";
     repo = "deltachat-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XAHOFCQGkTBsuWTGimxyIU1BAKo44myvj+0jYNPkezQ=";
+    hash = "sha256-WHNQuG6soNyp9OD15KWwQRdeoGQZsOQrYASAS7EVZyE=";
   };
 
   pnpmDeps = fetchPnpmDeps {
