From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copybara: 20261207 -> 20261221
Date: Tue, 22 Dec 2026 08:36:46 +0000
Message-ID: <605917.patch.ffa0a7404e22@nixpkgs.nixlore.dev>
In-Reply-To: <605917@nixpkgs.nixlore.dev>
References: <605917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605917/commits/ffa0a7404e2215ba844be1b77da28ef3bff419e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copybara/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copybara/package.nix b/pkgs/by-name/co/copybara/package.nix
index 887b787cba06..6a0c4f72acd1 100644
--- a/pkgs/by-name/co/copybara/package.nix
+++ b/pkgs/by-name/co/copybara/package.nix
@@ -14,14 +14,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "copybara";
-  version = "20261207";
+  version = "20261221";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://github.com/google/copybara/releases/download/v${finalAttrs.version}/copybara_deploy.jar";
-    hash = "sha256-GPqsXxlZJ856aqe4MANuVEDS7ypHhT+JDBnqd11lryM=";
+    hash = "sha256-065kzdOMngWNjzeVYTrCug3i78WajwN0WoO9AoxxvIw=";
   };
 
   nativeBuildInputs = [
