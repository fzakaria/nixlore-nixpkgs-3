From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gprojector: 3.4.8 -> 3.4.9
Date: Sat, 16 May 2026 13:24:40 +0000
Message-ID: <520914.patch.c8383bfaa3b9@nixpkgs.nixlore.dev>
In-Reply-To: <520914@nixpkgs.nixlore.dev>
References: <520914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520914/commits/c8383bfaa3b9a9d9ec0a19bdddde3f6e68619bcc
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gprojector/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gprojector/package.nix b/pkgs/by-name/gp/gprojector/package.nix
index 1357613e412b..2d2625ce5806 100644
--- a/pkgs/by-name/gp/gprojector/package.nix
+++ b/pkgs/by-name/gp/gprojector/package.nix
@@ -12,11 +12,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gprojector";
-  version = "3.4.8";
+  version = "3.4.9";
 
   src = fetchzip {
     url = "https://www.giss.nasa.gov/tools/gprojector/download/G.ProjectorJ-${finalAttrs.version}.tgz";
-    hash = "sha256-56CWuPp9Nu63yGn13AAZrvwE1xvKDZ7Idjbn2hbk0sI=";
+    hash = "sha256-F4sL5PFwCCUHJWPmO7/9yqMjcudxYOPMbqxE2pCNI8Q=";
   };
 
   desktopItems = [
