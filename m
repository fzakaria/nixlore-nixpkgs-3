From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] libvmi: Add platforms metadata
Date: Wed, 27 Jun 2018 22:44:53 +0000
Message-ID: <42683.patch.c5dff34ae1dd@nixpkgs.nixlore.dev>
In-Reply-To: <42683@nixpkgs.nixlore.dev>
References: <42683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42683/commits/c5dff34ae1ddba5d7e5d39b673cc69f99cd04197
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvmi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
index 41b0f539d2b9..bbeb6cce48a6 100644
--- a/pkgs/development/libraries/libvmi/default.nix
+++ b/pkgs/development/libraries/libvmi/default.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
       and accessing the vCPU registers.
     '';
     license = with licenses; [ gpl3 lgpl3 ];
+    platforms = platforms.linux;
     maintainers = with maintainers; [ lschuermann ];
   };
 }
