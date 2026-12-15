From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _64gram: 1.2.15 -> 1.2.16
Date: Tue, 15 Dec 2026 17:41:32 +0000
Message-ID: <602874.patch.414557a51659@nixpkgs.nixlore.dev>
In-Reply-To: <602874@nixpkgs.nixlore.dev>
References: <602874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602874/commits/414557a51659a1d859452bb22c1432897f193614
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.2.16
---
 pkgs/by-name/_6/_64gram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index 2fcb097b5d88..039e43c09cc1 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -10,13 +10,13 @@ telegram-desktop.override {
   inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
     pname = "64gram-unwrapped";
-    version = "1.2.15";
+    version = "1.2.16";
 
     src = fetchFromGitHub {
       owner = "TDesktop-x64";
       repo = "tdesktop";
       tag = "v${version}";
-      hash = "sha256-DqVvLH9Vwn80gFpF+ASzx2T4j/NCSDfAtcKNDhcs6N4=";
+      hash = "sha256-TtPaE0uXuhChLzup1QyXPItXjHIC4M09M6efs1OkG44=";
       fetchSubmodules = true;
     };
 
