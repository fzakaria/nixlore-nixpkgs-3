From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-core-utils: 7.5.3 -> 7.6.0
Date: Wed, 23 Dec 2026 09:48:38 +0000
Message-ID: <606332.patch.bc8409a42229@nixpkgs.nixlore.dev>
In-Reply-To: <606332@nixpkgs.nixlore.dev>
References: <606332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606332/commits/bc8409a42229e1fb28c64f808100cc826173a34b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 43c9d2b9c64dd0b19ce3d713e919f0d259dff449)
---
 pkgs/by-name/no/node-core-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
index 1c76f6081746..de2dd520c1b8 100644
--- a/pkgs/by-name/no/node-core-utils/package.nix
+++ b/pkgs/by-name/no/node-core-utils/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "node-core-utils";
-  version = "7.5.3";
+  version = "7.6.0";
 
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "node-core-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EeM8qUcBrqprEUvp8cfPcpTjFUMJHNm3lq0ZSQodKFM=";
+    hash = "sha256-+LIt8GoesxmlRUEDbkWCfOQDS82uQJd8auaJE/oGxps=";
   };
 
-  npmDepsHash = "sha256-ic9aVtDoAnRQ7CZ6Lz2xvpKjcsn3laCnG7yvIHXUW4k=";
+  npmDepsHash = "sha256-YNZbBHeUmLkDftbvvujymmUJvSWJKyYoLMlhvwy12MM=";
 
   dontNpmBuild = true;
   dontNpmPrune = true;
