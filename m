From: "Desmond O. Chang" <dochang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-udev-rules: 20150920 -> 20151108
Date: Wed, 11 Nov 2015 08:47:48 +0000
Message-ID: <10959.patch.a058329a2820@nixpkgs.nixlore.dev>
In-Reply-To: <10959@nixpkgs.nixlore.dev>
References: <10959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10959/commits/a058329a28200780ca7d1dc6a0208e822db26099
X-GitHub-Login: dochang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/android-udev-rules/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/android-udev-rules/default.nix b/pkgs/os-specific/linux/android-udev-rules/default.nix
index 137a362bcd8c..efc0e7bedb57 100644
--- a/pkgs/os-specific/linux/android-udev-rules/default.nix
+++ b/pkgs/os-specific/linux/android-udev-rules/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchgit }:
 
 stdenv.mkDerivation {
-  name = "android-udev-rules-20150920";
+  name = "android-udev-rules-20151108";
 
   src = fetchgit {
     url = "https://github.com/M0Rf30/android-udev-rules";
-    rev = "d2e89a3f6deb096071b15e18b9e3608a02d62437";
-    sha256 = "bdc553a1eb4efc4e85866f61f50f2c2f7b8d09d2eb5122afad7c9b38e0fdc4fb";
+    rev = "3d21377820694cf8412e1fd09be5caaad3a5eef8";
+    sha256 = "2f90bc5822144df916d11ff5312c3179f1b905a7b003aa86056aa24ba433c99b";
   };
 
   installPhase = ''
