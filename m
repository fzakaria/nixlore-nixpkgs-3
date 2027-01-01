From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-pce: 0-unstable-2026-11-22 -> 0-unstable-2026-12-27
Date: Fri, 01 Jan 2027 19:18:36 +0000
Message-ID: <610255.patch.bc54a4c19ca6@nixpkgs.nixlore.dev>
In-Reply-To: <610255@nixpkgs.nixlore.dev>
References: <610255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610255/commits/bc54a4c19ca63c08a04901d1baba88de90bed178
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101191836.ieIc3jRMLZPqNrhuDujR3VFCxh3o5awzMtyK6raHvcM@z>

---
 pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
index ff21d6cc5b4c..cba526aad8f5 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-pce";
-  version = "0-unstable-2026-11-22";
+  version = "0-unstable-2026-12-27";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-pce-libretro";
-    rev = "974fe085a9842be2069afc95beaf469a90e9ae44";
-    hash = "sha256-rlfs4xbIAnq0aXLaBAE4x1M2OUVv19Y4jF4JZOjvqv4=";
+    rev = "9d29fc8ba166da895ea883bf70eba8cfc9b759d1";
+    hash = "sha256-llDwFGOSAZ1AmZF/r6RMZuwaTLhf7aeamQNpNUXApkM=";
   };
 
   # Use the deployment target of nixpkgs
