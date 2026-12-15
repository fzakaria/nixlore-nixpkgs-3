From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro: 1.6.42 -> 1.7.25
Date: Tue, 15 Dec 2026 08:09:10 +0000
Message-ID: <602677.patch.5e262a8c18f5@nixpkgs.nixlore.dev>
In-Reply-To: <602677@nixpkgs.nixlore.dev>
References: <602677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602677/commits/5e262a8c18f50c6d14e01cd5c5f9e7127198144b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiro/package.nix  | 2 +-
 pkgs/by-name/ki/kiro/sources.json | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
index 26980c65a618..3cf77fa63e3c 100644
--- a/pkgs/by-name/ki/kiro/package.nix
+++ b/pkgs/by-name/ki/kiro/package.nix
@@ -15,7 +15,7 @@ in
   inherit useVSCodeRipgrep;
   commandLineArgs = extraCommandLineArgs;
 
-  version = "1.6.42";
+  version = "1.7.25";
   pname = "kiro";
 
   # You can find the current VSCode version in the About dialog:
diff --git a/pkgs/by-name/ki/kiro/sources.json b/pkgs/by-name/ki/kiro/sources.json
index fe4027a903b6..9de6b5d67098 100644
--- a/pkgs/by-name/ki/kiro/sources.json
+++ b/pkgs/by-name/ki/kiro/sources.json
@@ -1,10 +1,10 @@
 {
   "x86_64-linux": {
-    "url": "https://prod.download.desktop.kiro.dev/releases/stable/linux-x64/signed/1.6.42/tar/kiro-ide-1.6.42-stable-linux-x64.tar.gz",
-    "hash": "sha256-fgGJLwo5C/I3jS5dtDfmD7VsGiljbYGYI/2CGVcYUK8="
+    "url": "https://prod.download.desktop.kiro.dev/releases/stable/linux-x64/signed/1.7.25/tar/kiro-ide-1.7.25-stable-linux-x64.tar.gz",
+    "hash": "sha256-HiCoYEQ7G7etkPtFUBqn3gnRcEVE9S6r7ygKxsn8FKE="
   },
   "aarch64-darwin": {
-    "url": "https://prod.download.desktop.kiro.dev/releases/stable/darwin-arm64/signed/1.6.42/kiro-ide-1.6.42-stable-darwin-arm64.dmg",
-    "hash": "sha256-kC3L65cMNYWywq6k4KivosgHHQkaAYYmDB30jAZtkRo="
+    "url": "https://prod.download.desktop.kiro.dev/releases/stable/darwin-arm64/signed/1.7.25/kiro-ide-1.7.25-stable-darwin-arm64.dmg",
+    "hash": "sha256-pSpO3Z/nWwhQNXeZS5V318bstn3Lo4dAvNI+vnX0gzY="
   }
 }
