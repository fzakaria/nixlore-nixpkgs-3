From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aubio-ledfx: 0.4.12 -> 1.1.0
Date: Sun, 27 Dec 2026 11:19:49 +0000
Message-ID: <608009.patch.8fbc625615d7@nixpkgs.nixlore.dev>
In-Reply-To: <608009@nixpkgs.nixlore.dev>
References: <608009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608009/commits/8fbc625615d72e2b36bfe3a0f7a0ac8d080bd0e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aubio-ledfx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aubio-ledfx/default.nix b/pkgs/development/python-modules/aubio-ledfx/default.nix
index 4e90fdbc49ec..9a42a6b7e97f 100644
--- a/pkgs/development/python-modules/aubio-ledfx/default.nix
+++ b/pkgs/development/python-modules/aubio-ledfx/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aubio-ledfx";
-  version = "0.4.12";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LedFx";
     repo = "aubio-ledfx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g/VdeoQSkq8FB3uWK0A+KME7OCmQTa4gjr7iGDwq0gU=";
+    hash = "sha256-VuwUfJ08j5F1TpjSqw8jR39mklGZJd8H67Xlzdma+7U=";
   };
 
   build-system = [
