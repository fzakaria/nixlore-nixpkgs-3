From: "Antwane Mason" <ad.mason1413@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Android Studio Version Bump 2.2.3 -> 2.3.1
Date: Wed, 10 May 2017 22:04:14 +0000
Message-ID: <25689.patch.52adab444c16@nixpkgs.nixlore.dev>
In-Reply-To: <25689@nixpkgs.nixlore.dev>
References: <25689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25689/commits/52adab444c16977130652d40973cc0791790c10c
X-GitHub-Login: Admasnd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warning: In order to get the lastest sha256 hash, I used the build error output.
I could not find where the official sha256 hashes are published for Android Studio.
---
 pkgs/applications/editors/android-studio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 28b6b2b85ad4..494dcb26afa3 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -33,8 +33,8 @@
 
 let
 
-  version = "2.2.3.0";
-  build = "145.3537739";
+  version = "2.3.1.0";
+  build = "162.3871768";
 
   androidStudio = stdenv.mkDerivation {
     name = "android-studio";
@@ -98,7 +98,7 @@ let
     '';
     src = fetchurl {
       url = "https://dl.google.com/dl/android/studio/ide-zips/${version}/android-studio-ide-${build}-linux.zip";
-      sha256 = "10fmffkvvbnmgjxb4rq7rjwnn16jp5phw6div4n7hh2ad6spf8wq";
+      sha256 = "0cw483xxpc3alg5gv5gqfr2ri98pvdb5kzpmbn5jk04gcwhhylin";
     };
     meta = {
       description = "The Official IDE for Android";
