From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] resholve: 0.2.1 -> 0.3.0
Date: Thu, 23 Apr 2020 00:09:06 +0000
Message-ID: <85827.patch.86309b29e0f8@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/86309b29e0f8c6e89c9abb86a138ec7129be4f49
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/resholve.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
index e246304bb426..fe379b09cbd4 100644
--- a/pkgs/development/misc/resholve/resholve.nix
+++ b/pkgs/development/misc/resholve/resholve.nix
@@ -11,12 +11,12 @@
 , doCheck ? true
 }:
 let
-  version = "0.2.1";
+  version = "0.3.0";
   rSrc = fetchFromGitHub {
     owner = "abathur";
     repo = "resholve";
     rev = "v${version}";
-    hash = "sha256-plO5HPtKFELgCI0qgKe8fTNW2Ci5Qp7fIUK4i1zrRNk=";
+    hash = "sha256-K6S0a6y/2oBLW1oB3PO4di4KZEKDb0Yv3myUP8PwvXc=";
   };
   deps = callPackage ./deps.nix {
     /*
