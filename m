From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icloudpd: 1.36.2 -> 1.37.0
Date: Sun, 27 Dec 2026 16:02:13 +0000
Message-ID: <608113.patch.8c394a09ca82@nixpkgs.nixlore.dev>
In-Reply-To: <608113@nixpkgs.nixlore.dev>
References: <608113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608113/commits/8c394a09ca823ece1c894e91bdf342f29023275d
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icloudpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
index 8c76f783eb66..d6bca6aa58c6 100644
--- a/pkgs/by-name/ic/icloudpd/package.nix
+++ b/pkgs/by-name/ic/icloudpd/package.nix
@@ -9,14 +9,14 @@
 
 python314Packages.buildPythonApplication (finalAttrs: {
   pname = "icloudpd";
-  version = "1.36.2";
+  version = "1.37.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "icloud-photos-downloader";
     repo = "icloud_photos_downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0WeAH2S411ubEEaYQJmEzj1UeYmgGb23StTLEgdCLcQ=";
+    hash = "sha256-GyzHGl5UPPJV5J9/PbGZAc7nuFwnx88Yr6wQsXRtMWY=";
   };
 
   pythonRelaxDeps = true;
