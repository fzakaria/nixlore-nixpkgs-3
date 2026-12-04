From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli-bin: 0.71.1 -> 0.74.1
Date: Fri, 04 Dec 2026 22:00:12 +0000
Message-ID: <597683.patch.81e3980cd735@nixpkgs.nixlore.dev>
In-Reply-To: <597683@nixpkgs.nixlore.dev>
References: <597683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597683/commits/81e3980cd7351ae3ca3ded6a77d077619566af27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
index 4562c4d0af83..5410ab094556 100644
--- a/pkgs/by-name/ge/gemini-cli-bin/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-bin/package.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gemini-cli-bin";
-  version = "0.71.1";
+  version = "0.74.1";
 
   src = fetchzip {
     url = "https://github.com/google-gemini/gemini-cli/releases/download/v${finalAttrs.version}/gemini-cli-bundle.zip";
-    hash = "sha256-yxmc1dijTpg2ovDwdSmIufaC359PwJ8sVVVm5Kb9QoM=";
+    hash = "sha256-TeX+F7yPntiQqdVwgk+eFdxoLiJfCLx4oUxW0dOHcGI=";
     stripRoot = false;
   };
 
