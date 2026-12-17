From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon-desktop: 6.8.3 -> 6.8.4
Date: Thu, 17 Dec 2026 02:21:45 +0000
Message-ID: <603484.patch.584385f266e9@nixpkgs.nixlore.dev>
In-Reply-To: <603484@nixpkgs.nixlore.dev>
References: <603484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603484/commits/584385f266e96b3640cb7f16db58bef006554563
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinnamon-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-desktop/package.nix b/pkgs/by-name/ci/cinnamon-desktop/package.nix
index 5a75e578e1c6..0f573dbb08c1 100644
--- a/pkgs/by-name/ci/cinnamon-desktop/package.nix
+++ b/pkgs/by-name/ci/cinnamon-desktop/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-desktop";
-  version = "6.8.3";
+  version = "6.8.4";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-desktop";
     tag = finalAttrs.version;
-    hash = "sha256-KfGqB9XD5xAhuBO38rKifDkctdOKvUU5DSR0vs9Zt7Q=";
+    hash = "sha256-ylf6A4wGPDrWJhCPts+yAMWGnCUJFdgsf1E95Usrhmw=";
   };
 
   patches = [
