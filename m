From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grimblast: 0.1-unstable-2026-12-03 -> 0.1-unstable-2026-12-16
Date: Wed, 23 Dec 2026 03:23:45 +0000
Message-ID: <606256.patch.c57a8206362d@nixpkgs.nixlore.dev>
In-Reply-To: <606256@nixpkgs.nixlore.dev>
References: <606256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606256/commits/c57a8206362d114d9701b612895a19bcc2f25c45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimblast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grimblast/package.nix b/pkgs/by-name/gr/grimblast/package.nix
index 96796cf0dea2..737233230103 100644
--- a/pkgs/by-name/gr/grimblast/package.nix
+++ b/pkgs/by-name/gr/grimblast/package.nix
@@ -20,13 +20,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grimblast";
-  version = "0.1-unstable-2026-12-03";
+  version = "0.1-unstable-2026-12-16";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "contrib";
-    rev = "5b72d61f3fdfd350cb5719df56f6707d8746155a";
-    hash = "sha256-oVQgqdfKO/zZCqeLk5aGFuzuUvshMebf2V1Am0+wX4c=";
+    rev = "3af3395544b4dee65c58fdf62c46bbe152b74258";
+    hash = "sha256-409uTMzB+TfwWDHpO0rGKiPHHVPFHFAwQ42FLXYkfEc=";
   };
 
   strictDeps = true;
