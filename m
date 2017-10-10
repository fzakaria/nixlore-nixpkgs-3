From: "Kirill" <elephanttalk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] borgbackup: 1.0.11 -> 1.1.0
Date: Tue, 10 Oct 2017 15:48:56 +0000
Message-ID: <30287.patch.581b7755edd1@nixpkgs.nixlore.dev>
In-Reply-To: <30287@nixpkgs.nixlore.dev>
References: <30287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30287/commits/581b7755edd1c679b4b16c1ef685e1560d9f2652
X-GitHub-Login: indiscipline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/borg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/borg/default.nix b/pkgs/tools/backup/borg/default.nix
index 19495b6e1df6..a460adc1b755 100644
--- a/pkgs/tools/backup/borg/default.nix
+++ b/pkgs/tools/backup/borg/default.nix
@@ -2,7 +2,7 @@
 
 python3Packages.buildPythonApplication rec {
   name = "borgbackup-${version}";
-  version = "1.0.11";
+  version = "1.1.0";
   namePrefix = "";
 
   src = fetchurl {
