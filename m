From: "Ian-Woo Kim" <ianwookim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-support-repository: 14 -> 16
Date: Sun, 27 Sep 2015 07:06:12 +0000
Message-ID: <10085.patch.8fb8915affcc@nixpkgs.nixlore.dev>
In-Reply-To: <10085@nixpkgs.nixlore.dev>
References: <10085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10085/commits/8fb8915affcc3a0c9d4176ccf59970739859b5d0
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/support-repository.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/support-repository.nix b/pkgs/development/mobile/androidenv/support-repository.nix
index c0c2fb47fcdd..23f85de1af24 100644
--- a/pkgs/development/mobile/androidenv/support-repository.nix
+++ b/pkgs/development/mobile/androidenv/support-repository.nix
@@ -1,11 +1,11 @@
 {stdenv, fetchurl, unzip}:
 
 stdenv.mkDerivation rec {
-  version = "14";
+  version = "16";
   name = "android-support-repository-r${version}";
   src = fetchurl {
-    url = "http://dl-ssl.google.com/android/repository/android_m2repository_r${version}.zip";
-    sha256 = "027mmfzvs07nbp28vn6c6cgszqdrmmgwdfzda87936lpi5dwg34p";
+    url = "https://dl-ssl.google.com/android/repository/android_m2repository_r${version}.zip";
+    sha256 = "12sa66amisk4g9wlvwlmgrrkrv3iy70kpridhk4gjci7gsksalks";
   };
 
   buildCommand = ''
