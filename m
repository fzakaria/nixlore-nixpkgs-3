From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delta: 0.26.2 -> 0.26.3
Date: Wed, 30 Dec 2026 10:32:32 +0000
Message-ID: <609383.patch.1f9c83726208@nixpkgs.nixlore.dev>
In-Reply-To: <609383@nixpkgs.nixlore.dev>
References: <609383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609383/commits/1f9c83726208a6761c428718e3cb506c41e1d162
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dandavison/delta/releases/tag/0.26.3
Diff: https://github.com/dandavison/delta/compare/0.26.2...0.26.3
---
 pkgs/by-name/de/delta/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index 140694f163af..73d68eff032d 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "delta";
-  version = "0.26.2";
+  version = "0.26.3";
 
   src = fetchFromGitHub {
     owner = "dandavison";
     repo = "delta";
     tag = finalAttrs.version;
-    hash = "sha256-iylFYWQnHOXIhCYGIViv9nAGlBeLyIe9a3dtOsFf56M=";
+    hash = "sha256-eHRw9STCuH6fwq5rJSlAx6nNBzhVKPlns2ScDx6ZSoU=";
   };
 
-  cargoHash = "sha256-0opE/SSY190WTvv8mFaPTWBn1ZA7cpkNSxdWLLDvh8U=";
+  cargoHash = "sha256-wUk3uaa3UiNOXgm4HJvesRtegqbgu651YFxZh0t37to=";
 
   nativeBuildInputs = [
     installShellFiles
