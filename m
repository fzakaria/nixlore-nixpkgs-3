From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] libfprint-2-tod1-broadcom: 5.15.285-5.15.010.0 -> 5.15.377-5.15.021.0, update upstream tag
Date: Thu, 24 Dec 2026 09:41:11 +0000
Message-ID: <606832.patch.c4ce1dbd3c19@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/c4ce1dbd3c194df3771b4e662acb559934f79233
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 94a02e76c762f57175a0a6246570a78695489a65)
---
 pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
index 483abdd31b61..0ea9d2dd8c15 100644
--- a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
+++ b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
@@ -13,13 +13,12 @@
 #   * https://github.com/NixOS/nixpkgs/pull/260715
 let
   pname = "libfprint-2-tod1-broadcom";
-  version = "5.15.285-5.15.010.0";
+  version = "5.15.377-5.15.021.0";
 
   src = fetchgit {
-    url = "git://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-broadcom/";
-    branchName = "ubuntu/latest";
-    rev = "4372071d7296f40050b67e62ab256db71bd9ea30";
-    hash = "sha256-zJiRos0SrU1FxX8SfEnIv0cVy3snkRuTWaLy+MywF+Q=";
+    url = "https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-broadcom/";
+    tag = "upstream/${version}";
+    hash = "sha256-ulyq7vtM8moyzPmfXP3pyojPe90/BP/4DCI7ic5WPic=";
   };
 
   wrapperLibName = "wrapper-lib.so";
