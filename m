From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro: 1.7.25 -> 1.7.76
Date: Sun, 27 Dec 2026 10:21:34 +0000
Message-ID: <607982.patch.21fa75262d3b@nixpkgs.nixlore.dev>
In-Reply-To: <607982@nixpkgs.nixlore.dev>
References: <607982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607982/commits/21fa75262d3be24a6eb5d2f40593707041d120b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiro/package.nix  | 2 +-
 pkgs/by-name/ki/kiro/sources.json | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
index 3cf77fa63e3c..f668a321d269 100644
--- a/pkgs/by-name/ki/kiro/package.nix
+++ b/pkgs/by-name/ki/kiro/package.nix
@@ -15,7 +15,7 @@ in
   inherit useVSCodeRipgrep;
   commandLineArgs = extraCommandLineArgs;
 
-  version = "1.7.25";
+  version = "1.7.76";
   pname = "kiro";
 
   # You can find the current VSCode version in the About dialog:
diff --git a/pkgs/by-name/ki/kiro/sources.json b/pkgs/by-name/ki/kiro/sources.json
index 9de6b5d67098..7bf43d9d7d6f 100644
--- a/pkgs/by-name/ki/kiro/sources.json
+++ b/pkgs/by-name/ki/kiro/sources.json
@@ -1,10 +1,10 @@
 {
   "x86_64-linux": {
-    "url": "https://prod.download.desktop.kiro.dev/releases/stable/linux-x64/signed/1.7.25/tar/kiro-ide-1.7.25-stable-linux-x64.tar.gz",
-    "hash": "sha256-HiCoYEQ7G7etkPtFUBqn3gnRcEVE9S6r7ygKxsn8FKE="
+    "url": "https://prod.download.desktop.kiro.dev/releases/stable/linux-x64/signed/1.7.76/tar/kiro-ide-1.7.76-stable-linux-x64.tar.gz",
+    "hash": "sha256-O4lSWasTvvJ/tHSlFIyY2wrF3s0e0TC00apoYzRltnY="
   },
   "aarch64-darwin": {
-    "url": "https://prod.download.desktop.kiro.dev/releases/stable/darwin-arm64/signed/1.7.25/kiro-ide-1.7.25-stable-darwin-arm64.dmg",
-    "hash": "sha256-pSpO3Z/nWwhQNXeZS5V318bstn3Lo4dAvNI+vnX0gzY="
+    "url": "https://prod.download.desktop.kiro.dev/releases/stable/darwin-arm64/signed/1.7.76/kiro-ide-1.7.76-stable-darwin-arm64.dmg",
+    "hash": "sha256-seBobt072j74Z7H5GuAhpaZ1VUo1tA3GyBXDBq//PFA="
   }
 }
