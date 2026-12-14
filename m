From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traefik: 3.8.0 -> 3.8.2
Date: Mon, 14 Dec 2026 14:42:04 +0000
Message-ID: <602346.patch.8413ece35d2c@nixpkgs.nixlore.dev>
In-Reply-To: <602346@nixpkgs.nixlore.dev>
References: <602346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602346/commits/8413ece35d2cfba1011b79db8e473e34b6c413cb
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/traefik/traefik/compare/v3.8.0...v3.8.2

Changelog: https://github.com/traefik/traefik/raw/v3.8.2/CHANGELOG.md
---
 pkgs/by-name/tr/traefik/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index 078acae0d08c..2839090fa9b6 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -8,16 +8,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "traefik";
-  version = "3.8.0";
+  version = "3.8.2";
 
   # Archive with static assets for webui
   src = fetchzip {
     url = "https://github.com/traefik/traefik/releases/download/v${finalAttrs.version}/traefik-v${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-VInvElg1cea9a/3pi0bN7/KfcyYPlFHmWK1EEtxSJm0=";
+    hash = "sha256-umd2qVFo2uai+j1Z2HXDFfDlO5H7HmHM+VIvsz+Vbss=";
     stripRoot = false;
   };
 
-  vendorHash = "sha256-P+qkZYG81wVF09i0h3a2f8Qx90/QUulnkuV9YcQ7JJY=";
+  vendorHash = "sha256-i3NYs6h+8LjBNbBIO/MEeqPcETyC1E5ovoJfNGBSOHs=";
 
   proxyVendor = true;
 
