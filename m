From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellij-unwrapped: 0.46.1 -> 0.46.2
Date: Wed, 23 Dec 2026 20:07:16 +0000
Message-ID: <606603.patch.f00f791921fe@nixpkgs.nixlore.dev>
In-Reply-To: <606603@nixpkgs.nixlore.dev>
References: <606603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606603/commits/f00f791921fea5e91bdad966914d9576a62a137c
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/zellij-org/zellij/releases/tag/v0.46.2
---
 pkgs/by-name/ze/zellij-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zellij-unwrapped/package.nix b/pkgs/by-name/ze/zellij-unwrapped/package.nix
index 4451bb0a8960..f20abffcde82 100644
--- a/pkgs/by-name/ze/zellij-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zellij-unwrapped/package.nix
@@ -26,17 +26,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zellij-unwrapped";
-  version = "0.46.1";
+  version = "0.46.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "zellij-org";
     repo = "zellij";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sLH3ox4DY6JkrQAaI8IxnA7or1458gF4nEKBuPuQPI8=";
+    hash = "sha256-V1+E8RFsbvfuaE4G4ZEZL+bBwB+qAcjzVQ0SSy3Lmtw=";
   };
 
-  cargoHash = "sha256-qkXg4Vt+x3r1zka5htPtlO28B6bh+oiKGsinCdBASFA=";
+  cargoHash = "sha256-kvBlfcPbQMytQaU7GcGWIHtadU45lmlgDfXzBbd7j90=";
 
   # Omit vendored_curl to link against libcurl from nixpkgs.
   buildNoDefaultFeatures = true;
