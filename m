From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yay: 13.0.1 -> 13.1.1
Date: Sat, 31 Oct 2026 22:16:47 +0000
Message-ID: <581563.patch.1fbd914c4c34@nixpkgs.nixlore.dev>
In-Reply-To: <581563@nixpkgs.nixlore.dev>
References: <581563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581563/commits/1fbd914c4c34a9417d884409c0045c67644d9954
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yay/package.nix b/pkgs/by-name/ya/yay/package.nix
index b21565452989..aebb93b63264 100644
--- a/pkgs/by-name/ya/yay/package.nix
+++ b/pkgs/by-name/ya/yay/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "yay";
-  version = "13.0.1";
+  version = "13.1.1";
 
   src = fetchFromGitHub {
     owner = "Jguer";
     repo = "yay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Dcd0fcpQaFyA1vGSy+/lrTIgeWMFCWnh/rjB0OzySXo=";
+    hash = "sha256-7TWqjTNicmIiRwXoHmQ2dgNRn6Wdx/KPGTC7dwQTVtE=";
   };
 
-  vendorHash = "sha256-YOfEl8fFl4s8gV2l5QhTIGf8yX/NufRJb8cxa1YZRXM=";
+  vendorHash = "sha256-ZjXo7FeMhd7aowKrVfs47JLKR1RnDxHN73SdlAFzEHU=";
 
   subPackages = [ "." ];
 
