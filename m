From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] droast: 1.8.0 -> 1.12.0
Date: Sun, 20 Dec 2026 19:19:58 +0000
Message-ID: <605173.patch.3ffc9a85cfff@nixpkgs.nixlore.dev>
In-Reply-To: <605173@nixpkgs.nixlore.dev>
References: <605173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605173/commits/3ffc9a85cfff5b68dc4ae33d286478fcd7e75275
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/droast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/droast/package.nix b/pkgs/by-name/dr/droast/package.nix
index fc0803c215df..50bd3b46cb79 100644
--- a/pkgs/by-name/dr/droast/package.nix
+++ b/pkgs/by-name/dr/droast/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "droast";
-  version = "1.8.0";
+  version = "1.12.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "immanuwell";
     repo = "dockerfile-roast";
     tag = finalAttrs.version;
-    hash = "sha256-9vk3GM/mPt79+gytKIZczQC6LqhDYWwSAIHBGIrBv3g=";
+    hash = "sha256-DvvgrV6+IQwZe4ZOSWAeBLFkn6QxzjOvgJu0ilexRnI=";
   };
 
-  cargoHash = "sha256-tPLeZwban3tCw8XeBItpWjoavTA4vprY9vnaDjG25VA=";
+  cargoHash = "sha256-xBb2+PjsUTbIq9JgDrsQXIsLtclnrBGn/e7+nu9gv2Y=";
 
   # Some CLI tests require the source tree to be a Git checkout, which is not
   # available from the release archive used by fetchFromGitHub.
