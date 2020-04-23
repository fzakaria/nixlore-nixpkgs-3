From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] resholve: 0.2.0-1 -> 0.2.0
Date: Thu, 23 Apr 2020 00:09:04 +0000
Message-ID: <85827.patch.6bbf2513e60a@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/6bbf2513e60a93f32e4103f48ddeefb6e9905bcf
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/resholve.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
index 28bf1e7af14b..79cc862c77c6 100644
--- a/pkgs/development/misc/resholve/resholve.nix
+++ b/pkgs/development/misc/resholve/resholve.nix
@@ -11,12 +11,12 @@
 , doCheck ? true
 }:
 let
-  version = "0.2.0-1";
+  version = "0.2.0";
   rSrc = fetchFromGitHub {
     owner = "abathur";
     repo = "resholve";
     rev = "v${version}";
-    hash = "sha256-UncAz/dQjxsJcYC52sNT1R2Wl2X605TbyFe70e2APCk=";
+    hash = "sha256-4mgU0w/yg9MyArw8uJ8/t1ZReZnNMTteeKtCwG3tGzM=";
   };
   deps = callPackage ./deps.nix {
     /*
