From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] home-assistant-custom-lovelace-modules.tankerkoenig-card: 1.12.0 -> 1.12.1
Date: Sat, 21 Nov 2026 12:31:52 +0000
Message-ID: <591265.patch.afd92f37c530@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/afd92f37c530f91266db633df9f15ff271111c6d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/timmaurice/lovelace-tankerkoenig-card/compare/1.12.0...1.12.1

Changelog: https://github.com/timmaurice/lovelace-tankerkoenig-card/releases/tag/1.12.1
---
 .../custom-lovelace-modules/tankerkoenig-card/package.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix
index dccca9c8af56..e52c717038f3 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "tankerkoenig-card";
-  version = "1.12.0";
+  version = "1.12.1";
 
   src = fetchFromGitHub {
     owner = "timmaurice";
     repo = "lovelace-tankerkoenig-card";
     tag = finalAttrs.version;
-    hash = "sha256-ZA+w8Txd1kOjTwxYMRkAhTo+heAUzlEj8BS1v/hXwIw=";
+    hash = "sha256-d6OYeNZzVWCKR+fzqSMD8aVdErj+fdZtqVf5g+cEBXo=";
   };
 
-  npmDepsHash = "sha256-aBR8of1WgRm6Xx6jBNa1oje5UO6lPNOP0cFNfbBk+Ts=";
+  npmDepsHash = "sha256-UI7QhUyZCdqvcvSO3pAT/ulpk/+w21FVFS8u2St9xZk=";
 
   installPhase = ''
     runHook preInstall
