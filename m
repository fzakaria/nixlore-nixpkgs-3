From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rss-bridge: 2026-09-30 -> 2026-12-19
Date: Mon, 21 Dec 2026 08:48:05 +0000
Message-ID: <605390.patch.8569d4a537c3@nixpkgs.nixlore.dev>
In-Reply-To: <605390@nixpkgs.nixlore.dev>
References: <605390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605390/commits/8569d4a537c32ac4db042bea79a1b320599be90f
X-GitHub-Login: r-ryantm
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
