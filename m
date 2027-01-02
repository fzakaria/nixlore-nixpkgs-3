From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunar-vcs-plugin: 0.4.0 -> 0.5.0
Date: Sat, 02 Jan 2027 04:09:58 +0000
Message-ID: <610424.patch.d64a718a8027@nixpkgs.nixlore.dev>
In-Reply-To: <610424@nixpkgs.nixlore.dev>
References: <610424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610424/commits/d64a718a8027a95cf4d5384cffd00b62b1459857
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thunar-vcs-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thunar-vcs-plugin/package.nix b/pkgs/by-name/th/thunar-vcs-plugin/package.nix
index e7ecbbd05a72..6383d125a8c8 100644
--- a/pkgs/by-name/th/thunar-vcs-plugin/package.nix
+++ b/pkgs/by-name/th/thunar-vcs-plugin/package.nix
@@ -22,14 +22,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "thunar-vcs-plugin";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "thunar-plugins";
     repo = "thunar-vcs-plugin";
     tag = "thunar-vcs-plugin-${finalAttrs.version}";
-    hash = "sha256-VuTTao46/3JNzCHv7phCC8DCy9rjlEcMuGmGiIOSsMM=";
+    hash = "sha256-O4+Ik2I5VWCBUqFIu/lprueSE+P6vj55EacWQ+1JSNI=";
   };
 
   strictDeps = true;
