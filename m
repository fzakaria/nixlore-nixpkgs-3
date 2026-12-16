From: "cubewhy" <qby140326@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osu-lazer: 2026.1117.0 -> 2026.1215.0
Date: Wed, 16 Dec 2026 17:57:27 +0000
Message-ID: <603307.patch.be00d23099b0@nixpkgs.nixlore.dev>
In-Reply-To: <603307@nixpkgs.nixlore.dev>
References: <603307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603307/commits/be00d23099b0c4d8b36dc914f8d32c740ce9709e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit af5d4238e8cb098b2fca50a9176e108779d103e6)
---
 pkgs/by-name/os/osu-lazer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index 9a18e53f74f9..2eaf052d68f4 100644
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
