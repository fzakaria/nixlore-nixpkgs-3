From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-lotus: 7.1.0 -> 7.1.1
Date: Wed, 23 Dec 2026 13:54:38 +0000
Message-ID: <606413.patch.e256218d3ba1@nixpkgs.nixlore.dev>
In-Reply-To: <606413@nixpkgs.nixlore.dev>
References: <606413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606413/commits/e256218d3ba1376c430da11debf52677d65cb5fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-lotus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-lotus/package.nix b/pkgs/by-name/fc/fcitx5-lotus/package.nix
index f8dfb673ff64..73e8a77a070b 100644
--- a/pkgs/by-name/fc/fcitx5-lotus/package.nix
+++ b/pkgs/by-name/fc/fcitx5-lotus/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-lotus";
-  version = "7.1.0";
+  version = "7.1.1";
 
   src = fetchFromGitHub {
     owner = "LotusInputMethod";
     repo = "fcitx5-lotus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p0I+qFVUXJNCxbnO1hh/+4uj/eVES4pt90D3qL2V14Y=";
+    hash = "sha256-ZcYekuV8+PjO7vKRSN0RSg3/zc4bFsC2x1+1rnqrc3k=";
   };
 
   passthru = {
