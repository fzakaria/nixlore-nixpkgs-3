From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] semantic-release: 25.0.9 -> 26.0.3
Date: Mon, 16 Nov 2026 17:23:48 +0000
Message-ID: <589101.patch.dcfa194f8e30@nixpkgs.nixlore.dev>
In-Reply-To: <589101@nixpkgs.nixlore.dev>
References: <589101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589101/commits/dcfa194f8e30f414b90709cc41f8e5a138b30363
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semantic-release/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/semantic-release/package.nix b/pkgs/by-name/se/semantic-release/package.nix
index e8b440d23d78..e050e3d0898a 100644
--- a/pkgs/by-name/se/semantic-release/package.nix
+++ b/pkgs/by-name/se/semantic-release/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage rec {
   pname = "semantic-release";
-  version = "25.0.9";
+  version = "26.0.3";
 
   src = fetchFromGitHub {
     owner = "semantic-release";
     repo = "semantic-release";
     rev = "v${version}";
-    hash = "sha256-ZDJ9yoZovMR+C9LJOqa4PhHG/TnUGfDv0stXmcm3wmc=";
+    hash = "sha256-Z0U4KnfruknR6+IKeANDo+yIK+eXd61m3IRGFZH/9TM=";
   };
 
-  npmDepsHash = "sha256-De5kBSqArFMczd6e/dgMQIRF8jAn3+2V5PQ6tS09TKI=";
+  npmDepsHash = "sha256-Q29gdEYUYu2InL2fYgFqWB8SEJXo37HsZCFsocvFY5Y=";
 
   dontNpmBuild = true;
 
