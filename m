From: "Kirill" <elephanttalk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Rebase on nixos-unstable, fix hash.
Date: Tue, 10 Oct 2017 15:48:57 +0000
Message-ID: <30287.patch.9fa341c98995@nixpkgs.nixlore.dev>
In-Reply-To: <30287@nixpkgs.nixlore.dev>
References: <30287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30287/commits/9fa341c98995c58eb2c178373df6fb50fd64e81f
X-GitHub-Login: indiscipline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/borg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/borg/default.nix b/pkgs/tools/backup/borg/default.nix
index a460adc1b755..4368218ae7be 100644
--- a/pkgs/tools/backup/borg/default.nix
+++ b/pkgs/tools/backup/borg/default.nix
@@ -8,7 +8,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchurl {
     url = "https://github.com/borgbackup/borg/releases/download/"
       + "${version}/${name}.tar.gz";
-    sha256 = "14fjk5dfwmjkn7nmkbhhbrk3g1wfrn8arvqd5r9jaij534nzsvpw";
+    sha256 = "0vwyg0b4kxb0rspqwhvgi5c78dzimgkydf03wif27a40qhh1235l";
   };
 
   nativeBuildInputs = with python3Packages; [
