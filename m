From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] refind: mark as broken
Date: Fri, 17 Mar 2017 07:50:05 +0000
Message-ID: <23978.patch.6e14b22fe876@nixpkgs.nixlore.dev>
In-Reply-To: <23978@nixpkgs.nixlore.dev>
References: <23978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23978/commits/6e14b22fe876c906bb746fdfb0fb4e475497ece5
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/bootloaders/refind/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/bootloaders/refind/default.nix b/pkgs/tools/bootloaders/refind/default.nix
index ecc6bec3005d..74ea097d2f30 100644
--- a/pkgs/tools/bootloaders/refind/default.nix
+++ b/pkgs/tools/bootloaders/refind/default.nix
@@ -139,6 +139,7 @@ EOF
     homepage = http://refind.sourceforge.net/;
     maintainers = [ maintainers.AndersonTorres ];
     platforms = [ "i686-linux" "x86_64-linux" ];
+    broken = true;
   };
 
 }
