From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syft: 1.57.2 -> 1.58.0
Date: Thu, 17 Dec 2026 01:22:25 +0000
Message-ID: <603470.patch.d72a6f69da04@nixpkgs.nixlore.dev>
In-Reply-To: <603470@nixpkgs.nixlore.dev>
References: <603470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603470/commits/d72a6f69da04662ec203d58ba071606ad596da82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217012225.0-mtXen_InTcVrACuQGv27Bk240FpElsE5fEw5T_6js@z>

---
 pkgs/by-name/sy/syft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syft/package.nix b/pkgs/by-name/sy/syft/package.nix
index a36a33722707..a46e6b46498c 100644
--- a/pkgs/by-name/sy/syft/package.nix
+++ b/pkgs/by-name/sy/syft/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "syft";
-  version = "1.57.2";
+  version = "1.58.0";
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "syft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cgRWFMwN4xkEBhwJO/ya+wBIP17FAXhIk1LA25QSl1A=";
+    hash = "sha256-xualNd8AChZ5zhRgc3ZQf3ZSghi5BUEYLqrZjJvm+SU=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
   # hash mismatch with darwin
   proxyVendor = true;
 
-  vendorHash = "sha256-MZfuWNnVoowQSKCnJ8zHVoYMGpVDyOG9Ot1bzKqRTuc=";
+  vendorHash = "sha256-tEot06oI/0VqQtP9s6lJ8ht+Ssae+Mz1rvhth6yR1aQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
