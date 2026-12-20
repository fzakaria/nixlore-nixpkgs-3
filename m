From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lint-staged: 17.7.0 -> 17.7.1
Date: Sun, 20 Dec 2026 15:42:55 +0000
Message-ID: <605096.patch.87575d128659@nixpkgs.nixlore.dev>
In-Reply-To: <605096@nixpkgs.nixlore.dev>
References: <605096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605096/commits/87575d128659bc84b6f8853ccbaf4a052ad21bda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lint-staged/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lint-staged/package.nix b/pkgs/by-name/li/lint-staged/package.nix
index a7bf9f1cf772..f9087d62fa03 100644
--- a/pkgs/by-name/li/lint-staged/package.nix
+++ b/pkgs/by-name/li/lint-staged/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "lint-staged";
-  version = "17.7.0";
+  version = "17.7.1";
 
   src = fetchFromGitHub {
     owner = "lint-staged";
     repo = "lint-staged";
     rev = "v${version}";
-    hash = "sha256-tMuJHEeyu38CHgjtN+7Yg28bBGr3XEOllEhrYhc+rIw=";
+    hash = "sha256-N1MpzLPmMWxk1xjb8PU1YCe/F6sa8FCQVgs33j8sD7E=";
   };
 
-  npmDepsHash = "sha256-cnyEBHqOKeyUSK+OVAp3Bg68j4+eit62VLzk1PdrHIY=";
+  npmDepsHash = "sha256-+Z9H/9vXfru9ppo7YEt9G/tuWfhMoZz3yPrRs3YtrC0=";
 
   dontNpmBuild = true;
 
