From: "Tim Steinbach" <tsteinbach@trustwave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: 2.9 -> 2.10
Date: Wed, 23 Dec 2015 13:47:27 +0000
Message-ID: <11900.patch.d509f8a30a22@nixpkgs.nixlore.dev>
In-Reply-To: <11900@nixpkgs.nixlore.dev>
References: <11900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11900/commits/d509f8a30a2223841f81270bb727aedc2d5dac3b
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index e451370c9ebb..8e517930cfcc 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -35,11 +35,11 @@ rec {
   };
 
   gradleLatest = gradleGen rec {
-    name = "gradle-2.9";
+    name = "gradle-2.10";
 
     src = fetchurl {
       url = "http://services.gradle.org/distributions/${name}-bin.zip";
-      sha256 = "c9159ec4362284c0a38d73237e224deae6139cbde0db4f0f44e1c7691dd3de2f";
+      sha256 = "66406247f745fc6f05ab382d3f8d3e120c339f34ef54b86f6dc5f6efc18fbb13";
     };
   };
 
