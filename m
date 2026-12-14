From: "Myzel394" <50424412+Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] there: 2.0.0 -> 2.1.2
Date: Mon, 14 Dec 2026 09:47:14 +0000
Message-ID: <602255.patch.ac90d54b2ef9@nixpkgs.nixlore.dev>
In-Reply-To: <602255@nixpkgs.nixlore.dev>
References: <602255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602255/commits/ac90d54b2ef997437bcbf7566397f5b8de8afbd4
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dena-sohrabi/There/compare/v2.0.0...v2.1.2

Changelog: https://github.com/dena-sohrabi/There/releases/tag/v2.1.2
---
 pkgs/by-name/th/there/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/there/package.nix b/pkgs/by-name/th/there/package.nix
index b5e587fd310e..aa7ed859f232 100644
--- a/pkgs/by-name/th/there/package.nix
+++ b/pkgs/by-name/th/there/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "there";
-  version = "2.0.0";
+  version = "2.1.2";
 
   src = fetchzip {
     url = "https://github.com/dena-sohrabi/There/releases/download/v${finalAttrs.version}/There.zip";
-    hash = "sha256-p7AK9FfeycUgDfVk8HlKkjLBdOoTWAK/oGxlWSFykOc=";
+    hash = "sha256-dqJQ/aNLBVBoBR08K7PnKG6Jn6zwe2jaSnVNx/A2r2s=";
     stripRoot = false;
   };
 
