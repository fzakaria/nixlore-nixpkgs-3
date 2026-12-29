From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squashfuse: 0.6.5 -> 0.6.6
Date: Tue, 29 Dec 2026 02:23:02 +0000
Message-ID: <608780.patch.e07b6acb80b8@nixpkgs.nixlore.dev>
In-Reply-To: <608780@nixpkgs.nixlore.dev>
References: <608780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608780/commits/e07b6acb80b86aeb1329a142a44ebc8c266f4f9b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1b6ec0889f7174c7abdce808286304d1164940ab)
---
 pkgs/by-name/sq/squashfuse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/squashfuse/package.nix b/pkgs/by-name/sq/squashfuse/package.nix
index 7108451f63db..e1083453796b 100644
--- a/pkgs/by-name/sq/squashfuse/package.nix
+++ b/pkgs/by-name/sq/squashfuse/package.nix
@@ -16,13 +16,13 @@
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "squashfuse";
-  version = "0.6.5";
+  version = "0.6.6";
 
   src = fetchFromGitHub {
     owner = "vasi";
     repo = "squashfuse";
     rev = finalAttrs.version;
-    sha256 = "sha256-Uu2ixX+FHXuUvpghf9T00kaX+kOoe52TTEwMR5ckjWw=";
+    sha256 = "sha256-hy3F0yU7k7N46QQ+FkOXws2jHByp3rcBSvo3dSA8pv8=";
   };
 
   nativeBuildInputs = [
