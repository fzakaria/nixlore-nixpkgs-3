From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.light-entity-card: 7.0.0 -> 7.0.1
Date: Thu, 17 Dec 2026 21:48:44 +0000
Message-ID: <603955.patch.fbc66f843c6d@nixpkgs.nixlore.dev>
In-Reply-To: <603955@nixpkgs.nixlore.dev>
References: <603955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603955/commits/fbc66f843c6d34dff9098ffaa3a58ca1062725d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/light-entity-card/package.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
index 531ecf50bfa0..9bf1f5470e89 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "light-entity-card";
-  version = "7.0.0";
+  version = "7.0.1";
 
   src = fetchFromGitHub {
     owner = "ljmerza";
     repo = "light-entity-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pyQLSxsOGBLvfwTksWuGimGzjFz4Kl+3HnIIseYO5Hs=";
+    hash = "sha256-rX5puoKi0FD6b8bi0F1SVuZvQCgNfBw0gzDlXwMtz88=";
   };
 
-  npmDepsHash = "sha256-pOlNe8coQcIN4rimglLj0tqDNzNyVbsGW2+oUMtql5I=";
+  npmDepsHash = "sha256-xpuqpjPcD7S8gjEB1KTEn12hHVGSgPSX8bAK200mE0s=";
 
   installPhase = ''
     runHook preInstall
