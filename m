From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.auto-entities: 2.9.1 -> 2.10.0
Date: Mon, 28 Dec 2026 07:38:51 +0000
Message-ID: <608374.patch.d3e95ea9c994@nixpkgs.nixlore.dev>
In-Reply-To: <608374@nixpkgs.nixlore.dev>
References: <608374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608374/commits/d3e95ea9c9940e2e0165c00573d590c7454248cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/auto-entities/package.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
index 1f033f34bbcd..6f8a78941b1a 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "auto-entities";
-  version = "2.9.1";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "Lint-Free-Technology";
     repo = "lovelace-auto-entities";
     tag = "v${version}";
-    hash = "sha256-0oObnstnmniTxFmRByRn142f8iFYxeKre7fyu/df34s=";
+    hash = "sha256-Pief1WPABzjHsZ6iJPwUwDkVyLH8Pb/7sn8xm9pQQs8=";
   };
 
-  npmDepsHash = "sha256-rwMq5Pov2W0ECbQT4Zp1JdhiQ3e120oagXYJ6+B/LGc=";
+  npmDepsHash = "sha256-iHn4GjjiYOkF7rVTQcKbKeJzeh7fEAgfEPqR0xPRZIM=";
 
   installPhase = ''
     runHook preInstall
