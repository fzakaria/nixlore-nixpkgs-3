From: "Denis Redozubov" <denis.redozubov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update helm2 version
Date: Mon, 23 Mar 2020 14:48:09 +0000
Message-ID: <83219.patch.9adb9f65950c@nixpkgs.nixlore.dev>
In-Reply-To: <83219@nixpkgs.nixlore.dev>
References: <83219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83219/commits/9adb9f65950c0e829c6be0c1e75469b28eca4801
X-GitHub-Login: dredozubov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/helm2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/helm2/default.nix b/pkgs/applications/networking/cluster/helm2/default.nix
index 03862cd31325..c50d05094e60 100644
--- a/pkgs/applications/networking/cluster/helm2/default.nix
+++ b/pkgs/applications/networking/cluster/helm2/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "helm";
-  version = "2.16.3";
+  version = "2.16.5";
 
   src = fetchFromGitHub {
     owner = "helm";
