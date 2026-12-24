From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] exercise-timer: 1.9.1 -> 1.11.0
Date: Thu, 24 Dec 2026 09:41:23 +0000
Message-ID: <606832.patch.9b97fd1d7225@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/9b97fd1d7225dba1bb0f41e1ce8519e8003d42c8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094123.ct3Hcvt8hE6LuzEHZm6JsDgh9lG_zD_Pp7x-a1WaFcg@z>

changelog: https://gitlab.gnome.org/World/exercise-timer/-/blob/v1.11.0/CHANGELOG.md

diff: https://gitlab.gnome.org/World/exercise-timer/-/compare/v1.9.1...v1.11.0
(cherry picked from commit 98fbd8de360de538f658e7f8875796f5cfe9c235)
---
 pkgs/by-name/ex/exercise-timer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exercise-timer/package.nix b/pkgs/by-name/ex/exercise-timer/package.nix
index 08afdd270a82..6059d0d1caf7 100644
--- a/pkgs/by-name/ex/exercise-timer/package.nix
+++ b/pkgs/by-name/ex/exercise-timer/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "exercise-timer";
-  version = "1.9.1";
+  version = "1.11.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "exercise-timer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-81bGX5Oa5z5AbtYDzPcSyFsz0/zWcDw/Ky9n+EfnZNo=";
+    hash = "sha256-6Fu2vPyZH5jiU/L16ncxrSIlEDIHGlv9dluiZ4SGcg4=";
   };
 
   nativeBuildInputs = [
