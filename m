From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.nestopia: 0-unstable-2026-11-30 -> 0-unstable-2026-12-13
Date: Fri, 18 Dec 2026 18:30:44 +0000
Message-ID: <604343.patch.53133bf3a04e@nixpkgs.nixlore.dev>
In-Reply-To: <604343@nixpkgs.nixlore.dev>
References: <604343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604343/commits/53133bf3a04e37145ace6675bda7ff0675074d65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/nestopia.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/nestopia.nix b/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
index a81ff576e9de..3c62d1ef1813 100644
--- a/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "nestopia";
-  version = "0-unstable-2026-11-30";
+  version = "0-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "nestopia";
-    rev = "d613c2c38f6d30aea69394f62d26a45a8a0932dc";
-    hash = "sha256-chquHS+0TLn057EprydY795GVWs8gE4tyZxMlDsl3Sc=";
+    rev = "d071ee07c39b5501bb7de5122beae05e11649fc6";
+    hash = "sha256-BouH1W1xthYsVZunM+D9ME5U1p6nrAs6GqamG1I0x7o=";
   };
 
   makefile = "Makefile";
