From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osu-lazer: 2026.1117.0 -> 2026.1215.0
Date: Tue, 15 Dec 2026 15:03:58 +0000
Message-ID: <602805.patch.c6d12856f351@nixpkgs.nixlore.dev>
In-Reply-To: <602805@nixpkgs.nixlore.dev>
References: <602805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602805/commits/c6d12856f3511d958bd7873c857fcb887c5913ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osu-lazer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index 7e4fd4091715..f8658be346fc 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -23,13 +23,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "osu-lazer";
-  version = "2026.1117.0";
+  version = "2026.1215.0";
 
   src = fetchFromGitHub {
     owner = "ppy";
     repo = "osu";
     tag = "${finalAttrs.version}-lazer";
-    hash = "sha256-x8u0y/iGhEDbAv0Ay8UcN4rZxLSeb4JeUvEXUr/DdnE=";
+    hash = "sha256-GsNzPsI5+ZgXl+fB2pNPu0wdZ4rvqt71AdhDl6CcZB0=";
   };
 
   projectFile = "osu.Desktop/osu.Desktop.csproj";
