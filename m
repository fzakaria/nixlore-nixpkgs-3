From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] traefik: 3.8.0 -> 3.8.2
Date: Thu, 17 Dec 2026 21:48:00 +0000
Message-ID: <603954.patch.bbc2691efadd@nixpkgs.nixlore.dev>
In-Reply-To: <603954@nixpkgs.nixlore.dev>
References: <603954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603954/commits/bbc2691efadd7d2de21b55e354017f3dd3286663
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/traefik/traefik/compare/v3.8.0...v3.8.3

Changelog: https://github.com/traefik/traefik/raw/v3.8.3/CHANGELOG.md
(cherry picked from commit c8abffe579ad795347ac956530b9a6c4bc7445f7)
---
 pkgs/by-name/tr/traefik/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index 078acae0d08c..40d20a8b762a 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -8,16 +8,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "traefik";
-  version = "3.8.0";
+  version = "3.8.3";
 
   # Archive with static assets for webui
   src = fetchzip {
     url = "https://github.com/traefik/traefik/releases/download/v${finalAttrs.version}/traefik-v${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-VInvElg1cea9a/3pi0bN7/KfcyYPlFHmWK1EEtxSJm0=";
+    hash = "sha256-QAjKdU+LNhvLKbUeUFWE2NwjyXTNnqUkmlGyz93itJk=";
     stripRoot = false;
   };
 
-  vendorHash = "sha256-P+qkZYG81wVF09i0h3a2f8Qx90/QUulnkuV9YcQ7JJY=";
+  vendorHash = "sha256-H62z7vDsK1rjZZvWZ0veXfQh+JJlzLM2FEXRxdX329g=";
 
   proxyVendor = true;
 
