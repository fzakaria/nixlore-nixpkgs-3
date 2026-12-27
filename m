From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] icloudpd: 1.34.0 -> 1.35.0
Date: Sun, 27 Dec 2026 08:19:40 +0000
Message-ID: <607954.patch.010cd9dec96d@nixpkgs.nixlore.dev>
In-Reply-To: <607954@nixpkgs.nixlore.dev>
References: <607954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607954/commits/010cd9dec96d656445e444e74904509654254bea
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream changelog: https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/tag/v1.35.0
---
 pkgs/by-name/ic/icloudpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
index a5b9a42947ca..b1cf539bbe89 100644
--- a/pkgs/by-name/ic/icloudpd/package.nix
+++ b/pkgs/by-name/ic/icloudpd/package.nix
@@ -9,14 +9,14 @@
 
 python314Packages.buildPythonApplication (finalAttrs: {
   pname = "icloudpd";
-  version = "1.34.0";
+  version = "1.35.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "icloud-photos-downloader";
     repo = "icloud_photos_downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wMexR4222bsmZH058uyKngYCORAfgpzU6xBB5i/1FDU=";
+    hash = "sha256-rhX+8RdiwhnwSUEwXBOiABDv67t44PAIcYhlTVLd8Mw=";
   };
 
   pythonRelaxDeps = true;
