From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] libvmi: Add gpl3 license in addition to lgpl3
Date: Wed, 27 Jun 2018 22:44:51 +0000
Message-ID: <42683.patch.5505da90b0ea@nixpkgs.nixlore.dev>
In-Reply-To: <42683@nixpkgs.nixlore.dev>
References: <42683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42683/commits/5505da90b0eab1360f60aa627dcb24d91b015d6d
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvmi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
index 1a216f5f3b13..1eb3e1a15d65 100644
--- a/pkgs/development/libraries/libvmi/default.nix
+++ b/pkgs/development/libraries/libvmi/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
       details of a running virtual machine by viewing its memory, trapping on hardware events,
       and accessing the vCPU registers.
     '';
-    license = [ licenses.lgpl3 ];
+    license = with licenses; [ gpl3 lgpl3 ];
     maintainers = with maintainers; [ lschuermann ];
   };
 }
