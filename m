From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rss-bridge: 2026-09-30 -> 2026-12-19
Date: Wed, 30 Dec 2026 01:41:26 +0000
Message-ID: <609236.patch.67a23c107f10@nixpkgs.nixlore.dev>
In-Reply-To: <609236@nixpkgs.nixlore.dev>
References: <609236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609236/commits/67a23c107f100ab6475491dbf8cd73cc727fa073
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rss-bridge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rss-bridge/package.nix b/pkgs/by-name/rs/rss-bridge/package.nix
index 20359e25d956..8aeb6e19ee66 100644
--- a/pkgs/by-name/rs/rss-bridge/package.nix
+++ b/pkgs/by-name/rs/rss-bridge/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rss-bridge";
-  version = "2026-09-30";
+  version = "2026-12-19";
 
   src = fetchFromGitHub {
     owner = "RSS-Bridge";
     repo = "rss-bridge";
     rev = finalAttrs.version;
-    sha256 = "sha256-QHIfCe6bP/m+UTC5bZUh94fxM3gAtEvWDkf3MyaGb7I=";
+    sha256 = "sha256-IWUE73LFHVZ0dcoXputnsLSmM9wlHbvrNuwqYhqpRqU=";
   };
 
   installPhase = ''
