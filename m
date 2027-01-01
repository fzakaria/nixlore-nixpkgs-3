From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.quick-notes: 1.0.0 -> 1.4.3
Date: Fri, 01 Jan 2027 21:38:28 +0000
Message-ID: <610306.patch.d99d67857d5f@nixpkgs.nixlore.dev>
In-Reply-To: <610306@nixpkgs.nixlore.dev>
References: <610306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610306/commits/d99d67857d5f240f326c0d5a48fb67135883b3d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..3ff4732760f9 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -210,10 +210,10 @@ in
   });
   quick-notes = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-quick-notes";
-    version = "1.0.0";
+    version = "1.4.3";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/quick-notes/${finalAttrs.version}";
-      hash = "sha256-Hh9tTuL0OGSxZWUj2seYD6038ny1DubInpSdtAntOgU=";
+      hash = "sha256-pqD4r0CAI+q7YM9LD++AUfi5ywiI8n5c1ctLhSD9rXs=";
       extension = "zip";
       stripRoot = false;
     };
