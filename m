From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] icloudpd: 1.35.0 -> 1.36.2
Date: Sun, 27 Dec 2026 08:19:41 +0000
Message-ID: <607954.patch.f0d1c39603e7@nixpkgs.nixlore.dev>
In-Reply-To: <607954@nixpkgs.nixlore.dev>
References: <607954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607954/commits/f0d1c39603e794b5240d7514d68e203beec392d9
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream changelogs:

- https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/tag/v1.36.0
- https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/tag/v1.36.1
- https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/tag/v1.36.2

(cherry picked from commit 4041b4168598d8e89df0921321ec47e94e9b3669)
---
 pkgs/by-name/ic/icloudpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
index b1cf539bbe89..6a8346b594a8 100644
--- a/pkgs/by-name/ic/icloudpd/package.nix
+++ b/pkgs/by-name/ic/icloudpd/package.nix
@@ -9,14 +9,14 @@
 
 python314Packages.buildPythonApplication (finalAttrs: {
   pname = "icloudpd";
-  version = "1.35.0";
+  version = "1.36.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "icloud-photos-downloader";
     repo = "icloud_photos_downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rhX+8RdiwhnwSUEwXBOiABDv67t44PAIcYhlTVLd8Mw=";
+    hash = "sha256-0WeAH2S411ubEEaYQJmEzj1UeYmgGb23StTLEgdCLcQ=";
   };
 
   pythonRelaxDeps = true;
