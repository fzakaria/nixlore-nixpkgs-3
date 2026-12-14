From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.tankerkoenig-card: 1.11.0 -> 1.12.0
Date: Mon, 14 Dec 2026 23:46:24 +0000
Message-ID: <602569.patch.5ea99e6d9978@nixpkgs.nixlore.dev>
In-Reply-To: <602569@nixpkgs.nixlore.dev>
References: <602569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602569/commits/5ea99e6d997879ada19392736087f7fc2bef6ea1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/tankerkoenig-card/package.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix
index e5a1c540ba50..dccca9c8af56 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "tankerkoenig-card";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "timmaurice";
     repo = "lovelace-tankerkoenig-card";
     tag = finalAttrs.version;
-    hash = "sha256-dj54kaZSJMSPP9GkCtkCVqWPNAAX0V7btnb1cGBT3Vs=";
+    hash = "sha256-ZA+w8Txd1kOjTwxYMRkAhTo+heAUzlEj8BS1v/hXwIw=";
   };
 
-  npmDepsHash = "sha256-ZqoC3Y3j3VYzRR+M8t1aX1LlpaiYkX0pm2pm8ZGJP0o=";
+  npmDepsHash = "sha256-aBR8of1WgRm6Xx6jBNa1oje5UO6lPNOP0cFNfbBk+Ts=";
 
   installPhase = ''
     runHook preInstall
