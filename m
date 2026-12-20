From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llmserve: 0.0.11 -> 0.0.11
Date: Sun, 20 Dec 2026 19:21:15 +0000
Message-ID: <605174.patch.fa1e8a6629ef@nixpkgs.nixlore.dev>
In-Reply-To: <605174@nixpkgs.nixlore.dev>
References: <605174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605174/commits/fa1e8a6629eff688e09de20ebc9f51e668db4a2e
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AlexsJones/llmserve/blob/vrefs/tags/v0.0.11/CHANGELOG.md
---
 pkgs/by-name/ll/llmserve/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llmserve/package.nix b/pkgs/by-name/ll/llmserve/package.nix
index e50adcffb25b..a45319ff87d7 100644
--- a/pkgs/by-name/ll/llmserve/package.nix
+++ b/pkgs/by-name/ll/llmserve/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "llmserve";
-  version = "0.0.10";
+  version = "0.0.11";
 
   src = fetchFromGitHub {
     owner = "AlexsJones";
     repo = "llmserve";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V0DtCjTQhgfO/WQy/OZc2ayDY9nl2YzstCnsoRAJDFo=";
+    hash = "sha256-uN873bSIgyUUSYk5v2Reu0i8Ueei7g8xlmQQHNme9cE=";
   };
 
-  cargoHash = "sha256-5svPhLTpWfJgDVNyoytF42efiXzSZ2vbbrglSuNl3Ck=";
+  cargoHash = "sha256-ljuxWEgz2hctL4QO+UuvYlM/BwgyuRmKWlnRnzwnqzY=";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
