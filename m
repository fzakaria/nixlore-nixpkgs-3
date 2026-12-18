From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.picodrive: 0-unstable-2026-09-26 -> 0-unstable-2026-12-16
Date: Fri, 18 Dec 2026 12:05:58 +0000
Message-ID: <604185.patch.e53d3fea22fb@nixpkgs.nixlore.dev>
In-Reply-To: <604185@nixpkgs.nixlore.dev>
References: <604185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604185/commits/e53d3fea22fbaf917ef0428d74fdcdd73a35d7e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/picodrive.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/picodrive.nix b/pkgs/by-name/li/libretroPackages/cores/picodrive.nix
index fc0969173616..ed8ad23e1503 100644
--- a/pkgs/by-name/li/libretroPackages/cores/picodrive.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/picodrive.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "picodrive";
-  version = "0-unstable-2026-09-26";
+  version = "0-unstable-2026-12-16";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "picodrive";
-    rev = "1890c2932234c9d30f4cd3851d02228baae8f09e";
-    hash = "sha256-WJfg7a+FeOsqk0Hynf3qBbR0JSzYKj1J+ee8fFzY/zE=";
+    rev = "dbdec263599e9aed2a845899ee7e2c32ee74ef0c";
+    hash = "sha256-YbNkayHcVShroSgTb/iU0iwNf2TYCIjZ1giWmUIhlSY=";
     fetchSubmodules = true;
   };
 
