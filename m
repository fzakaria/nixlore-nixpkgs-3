From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! irati: init at git-2018-04-23
Date: Sun, 29 Apr 2018 23:01:47 +0000
Message-ID: <39691.patch.89c8b15f93b7@nixpkgs.nixlore.dev>
In-Reply-To: <39691@nixpkgs.nixlore.dev>
References: <39691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39691/commits/89c8b15f93b7a4f90eaab32c5c856a75871286da
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/irati/srcs.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/irati/srcs.nix b/pkgs/os-specific/linux/irati/srcs.nix
index a7c067fbc26c..0f90bfdf2ba0 100644
--- a/pkgs/os-specific/linux/irati/srcs.nix
+++ b/pkgs/os-specific/linux/irati/srcs.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchFromGitHub }:
 rec {
-  version = "git-2018-04-23";
+  version = "git-2018-06-07";
 
   src = fetchFromGitHub {
     owner = "IRATI";
     repo = "stack";
-    rev = "4a5ba0df45d877cea4a82d8b3ed6c526c0f25d98";
-    sha256 = "1jgf6fybdbk0xhy9kbgiv5mjpjpd8bdmc316i6mybmrl34x736bn";
+    rev = "9a280d8a1e49892331161f264720afc36619a9ab";
+    sha256 = "1yb0g2msrrw5cad0nc5wh9fxaclskwfqcxl34cbi4iv6v52v2dr9";
   };
 
   prePatch = ''
