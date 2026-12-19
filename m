From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio-tools: 15859902 -> 17093898
Date: Sat, 19 Dec 2026 19:01:18 +0000
Message-ID: <604758.patch.5ce2bf9f8106@nixpkgs.nixlore.dev>
In-Reply-To: <604758@nixpkgs.nixlore.dev>
References: <604758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604758/commits/5ce2bf9f81061c1540c7ac1d3f094c031bc03202
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01746871309e5b9f9a4f1e441ab4c924a5c8161a)
---
 pkgs/by-name/an/android-studio-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/android-studio-tools/package.nix b/pkgs/by-name/an/android-studio-tools/package.nix
index ea2d93edd66f..be38ae3794b5 100644
--- a/pkgs/by-name/an/android-studio-tools/package.nix
+++ b/pkgs/by-name/an/android-studio-tools/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "android-studio-tools";
-  version = "15859902";
+  version = "17093898";
 
   src = fetchzip {
     # The only difference between the Linux and Mac versions is a single comment at the top of all the scripts
     # Therefore, we will use the Linux version and just patch the comment
-    url = "https://dl.google.com/android/repository/commandlinetools-linux-15859902_latest.zip";
-    hash = "sha256-tCbccw7qa7ncHGyWPWjwQOpaisN3QMRYXRpK7WtyjWY=";
+    url = "https://dl.google.com/android/repository/commandlinetools-linux-17093898_latest.zip";
+    hash = "sha256-6PGVYGYE6+fFuWRATDLSpRQveDedKWD1RyC9DbVt8KQ=";
   };
 
   postPatch = ''
