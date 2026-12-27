From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icloudpd: 1.36.2 -> 1.37.1
Date: Sun, 27 Dec 2026 16:02:13 +0000
Message-ID: <608113.patch.4bc282aa98ad@nixpkgs.nixlore.dev>
In-Reply-To: <608113@nixpkgs.nixlore.dev>
References: <608113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608113/commits/4bc282aa98ad9c92aa943d643d468ec294813f46
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227160213.Uqp3K77onMNf5iVn1UL2bAlpC6DRapB0vlfEpT9aRcU@z>

---
 pkgs/by-name/ic/icloudpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
index 8c76f783eb66..4e883e3eb1ab 100644
--- a/pkgs/by-name/ic/icloudpd/package.nix
+++ b/pkgs/by-name/ic/icloudpd/package.nix
@@ -9,14 +9,14 @@
 
 python314Packages.buildPythonApplication (finalAttrs: {
   pname = "icloudpd";
-  version = "1.36.2";
+  version = "1.37.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "icloud-photos-downloader";
     repo = "icloud_photos_downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0WeAH2S411ubEEaYQJmEzj1UeYmgGb23StTLEgdCLcQ=";
+    hash = "sha256-gTmL/IDqrcdjbw2I0MgJD7rLKAAKb8tDohXKEUyqhnU=";
   };
 
   pythonRelaxDeps = true;
