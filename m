From: "Luca Favatella" <lucafavatella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] androidenv: fix default platform-tools to a known one
Date: Mon, 09 Mar 2020 03:52:07 +0000
Message-ID: <82118.patch.3286057969c5@nixpkgs.nixlore.dev>
In-Reply-To: <82118@nixpkgs.nixlore.dev>
References: <82118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82118/commits/3286057969c5e6bdb014595372b746708870f321
X-GitHub-Login: lucafavatella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/compose-android-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 3cff323a8dc9..f98547011bde 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -1,7 +1,7 @@
 {requireFile, autoPatchelfHook, pkgs, pkgs_i686, licenseAccepted ? false}:
 
 { toolsVersion ? "25.2.5"
-, platformToolsVersion ? "28.0.1"
+, platformToolsVersion ? "29.0.6"
 , buildToolsVersions ? [ "28.0.3" ]
 , includeEmulator ? false
 , emulatorVersion ? "30.0.3"
