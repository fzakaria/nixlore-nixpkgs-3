From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bark-server: 2.4.0 -> 2.4.1
Date: Fri, 18 Dec 2026 00:04:08 +0000
Message-ID: <604010.patch.7d7fc0c53c1e@nixpkgs.nixlore.dev>
In-Reply-To: <604010@nixpkgs.nixlore.dev>
References: <604010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604010/commits/7d7fc0c53c1efadd3d0acfcf1004515503bbbc71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bark-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bark-server/package.nix b/pkgs/by-name/ba/bark-server/package.nix
index 4763ed282e6a..afb06eeaecd6 100644
--- a/pkgs/by-name/ba/bark-server/package.nix
+++ b/pkgs/by-name/ba/bark-server/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "bark-server";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "Finb";
     repo = "bark-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HlgXHKnrdkSEwi4XbjUAv1oaII5bstpfGrYDCeVMRlg=";
+    hash = "sha256-sqJxb0CkZGYRsqM2B5ihBaW+J/srB/vv9MKLTYOyPYc=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
