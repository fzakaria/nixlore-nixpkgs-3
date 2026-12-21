From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dms: 1.8.0 -> 1.9.0
Date: Mon, 21 Dec 2026 02:32:25 +0000
Message-ID: <605320.patch.125e9dbcc924@nixpkgs.nixlore.dev>
In-Reply-To: <605320@nixpkgs.nixlore.dev>
References: <605320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605320/commits/125e9dbcc9246b829a49d9450bf93e607b740ed4
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07d46f37bee5cd8394de65aba1eac44eea07bc30)
---
 pkgs/by-name/dm/dms/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dm/dms/package.nix b/pkgs/by-name/dm/dms/package.nix
index 2f29d6089124..fa1099653336 100644
--- a/pkgs/by-name/dm/dms/package.nix
+++ b/pkgs/by-name/dm/dms/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dms";
-  version = "1.8.0";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "anacrolix";
     repo = "dms";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WeilPG0eOarwFxp67/ebvyFu/99DmDoSg6llE/3Fz+0=";
+    hash = "sha256-n7H83WL9Z3FB7hG+vncGyB2YL6Vp6n4C6PImnLLvuY0=";
   };
 
-  vendorHash = "sha256-kzdh2xlUQCFA9cCixy8h2WkbhDTW5PHxnAKEJwcgkOE=";
+  vendorHash = "sha256-4UqPdHDej9KWhwaAsxr5989X6DkNimXbnhLvqgRgKhI=";
 
   meta = {
     homepage = "https://github.com/anacrolix/dms";
