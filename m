From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mieru: 3.40.0 -> 3.41.0
Date: Tue, 15 Dec 2026 11:30:34 +0000
Message-ID: <602734.patch.5c7a5eb81b39@nixpkgs.nixlore.dev>
In-Reply-To: <602734@nixpkgs.nixlore.dev>
References: <602734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602734/commits/5c7a5eb81b397a8218e54d60e328f50dcb387468
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mieru/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mieru/package.nix b/pkgs/by-name/mi/mieru/package.nix
index e7bf4c2434a2..d3aa2a9ee3a2 100644
--- a/pkgs/by-name/mi/mieru/package.nix
+++ b/pkgs/by-name/mi/mieru/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mieru";
-  version = "3.40.0";
+  version = "3.41.0";
 
   src = fetchFromGitHub {
     owner = "enfein";
     repo = "mieru";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-aE7lQQW3ZBlok0avLfcYgcmAdZAiwuZ3JRb9Lq+h1to=";
+    hash = "sha256-6yURJh8fsOzS44ojt6Y+bvHzsmGXShqbmtNQ6OlUZak=";
   };
 
   vendorHash = "sha256-pKcdvP38fZ2KFYNDx6I4TfmnnvWKzFDvz80xMkUojqM=";
