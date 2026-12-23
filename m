From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-core-utils: 7.6.0 -> 7.8.0
Date: Wed, 23 Dec 2026 10:02:33 +0000
Message-ID: <606338.patch.caa156126d44@nixpkgs.nixlore.dev>
In-Reply-To: <606338@nixpkgs.nixlore.dev>
References: <606338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606338/commits/caa156126d44647d15b810474829074ddff420c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b86c6ba1aff603a51794ce005bcc7716a144873f)
---
 pkgs/by-name/no/node-core-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
index de2dd520c1b8..409bb4a90ff7 100644
--- a/pkgs/by-name/no/node-core-utils/package.nix
+++ b/pkgs/by-name/no/node-core-utils/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "node-core-utils";
-  version = "7.6.0";
+  version = "7.8.0";
 
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "node-core-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+LIt8GoesxmlRUEDbkWCfOQDS82uQJd8auaJE/oGxps=";
+    hash = "sha256-xQT1dj3EGIF+Q3tWKbrmcDD359Mt34TYpl944M87H8k=";
   };
 
-  npmDepsHash = "sha256-YNZbBHeUmLkDftbvvujymmUJvSWJKyYoLMlhvwy12MM=";
+  npmDepsHash = "sha256-QkqY6O+JMyM5y0BZGghZOwwLySFoduhlBNdPV07I/ao=";
 
   dontNpmBuild = true;
   dontNpmPrune = true;
