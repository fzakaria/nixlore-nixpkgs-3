From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vuetorrent: 2.38.0 -> 2.40.0
Date: Thu, 24 Dec 2026 11:34:31 +0000
Message-ID: <606865.patch.520d4cdea4a3@nixpkgs.nixlore.dev>
In-Reply-To: <606865@nixpkgs.nixlore.dev>
References: <606865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606865/commits/520d4cdea4a3ab0d5103208a5f9655a5dd55fa21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vuetorrent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vuetorrent/package.nix b/pkgs/by-name/vu/vuetorrent/package.nix
index a816ba02cdac..15ad4ebcd210 100644
--- a/pkgs/by-name/vu/vuetorrent/package.nix
+++ b/pkgs/by-name/vu/vuetorrent/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "vuetorrent";
-  version = "2.38.0";
+  version = "2.40.0";
 
   src = fetchFromGitHub {
     owner = "VueTorrent";
     repo = "VueTorrent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KNTHLXYixJRt2GAIWj4dDD3GPnkMMXAm49kJtBT0I7E=";
+    hash = "sha256-dl2na302m0rHHDtf8FkS1l4xWlygJxp5OhHBW3Wu1b4=";
   };
 
-  npmDepsHash = "sha256-wg+sr4e0F5vczUKPQlU2Md4smpFxtoTBSRMrDTzqkAQ=";
+  npmDepsHash = "sha256-ImMz1JvfOuLcbp+ynlwz4TpMOsMqj+iqUkXNjeLH0Cc=";
 
   installPhase = ''
     runHook preInstall
