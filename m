From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] libfprint-2-tod1-broadcom-cv3plus: 6.3.299-6.3.040.0 -> 6.4.372-6.4.062.0, update upstream tag
Date: Thu, 24 Dec 2026 09:41:13 +0000
Message-ID: <606832.patch.26167bf5e86a@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/26167bf5e86a4c08bdc5b303ef8df86564ab9262
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93a82eb6fbee528f91e301b3bdc9c2c34f970bb5)
---
 .../li/libfprint-2-tod1-broadcom-cv3plus/package.nix     | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
index 4d47843ea426..f96a0b63ce80 100644
--- a/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
+++ b/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
@@ -10,13 +10,12 @@
 
 let
   pname = "libfprint-2-tod1-broadcom-cv3plus";
-  version = "6.3.299-6.3.040.0";
+  version = "6.4.372-6.4.062.0";
 
   src = fetchgit {
-    url = "git://git.launchpad.net/~oem-solutions-engineers/pc-enablement/+git/libfprint-2-tod1-broadcom-cv3plus/";
-    branchName = "ubuntu/latest";
-    rev = "ac7a8ab2318216e603c8c23b279bbad28a301d3";
-    hash = "sha256-4JwoUuvskj8GqTUQpKBECCL+jkSfxpaukqRTTVTmSLk=";
+    url = "https://git.launchpad.net/~oem-solutions-engineers/pc-enablement/+git/libfprint-2-tod1-broadcom-cv3plus/";
+    tag = "upstream/${version}";
+    hash = "sha256-sBndqe97UIiwDru2HWrcw39Omr0dQvAqUFHHOoRh+qw=";
   };
 
   wrapperLibName = "wrapper-lib.so";
