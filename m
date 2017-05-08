From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] linux-testing-bcachefs: 43e3159 -> 87a9a6e
Date: Mon, 08 May 2017 00:37:30 +0000
Message-ID: <25603.patch.d5c7decd697c@nixpkgs.nixlore.dev>
In-Reply-To: <25603@nixpkgs.nixlore.dev>
References: <25603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25603/commits/d5c7decd697c903f40b4e6b4d30e079000e8f4c9
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
index e7dcf1c7b153..3e7949da0675 100644
--- a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
+++ b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
@@ -8,8 +8,8 @@ import ./generic.nix (args // rec {
 
   src = fetchgit {
     url = "https://evilpiepirate.org/git/bcachefs.git";
-    rev = "43e3159567958ea70c8a95d98fdb6e881153a656";
-    sha256 = "1595l2wabf74q8fb7fk14mz5iv7x7wk9nhjddyd9v3v5nw9krm4v";
+    rev = "87a9a6efd0ab602fc8d429fe75c427f1ac278f41";
+    sha256 = "0h73r7ypqcwcsfzkxdwcvli96cig3gmnyhfw251fv2bsyq26ik9f";
   };
 
   extraConfig = ''
