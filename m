From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grub2: add moraxyc to maintainers
Date: Wed, 25 Nov 2026 11:46:59 +0000
Message-ID: <593013.patch.8670bdb01810@nixpkgs.nixlore.dev>
In-Reply-To: <593013@nixpkgs.nixlore.dev>
References: <593013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593013/commits/8670bdb018106c5ef3198fc1695703312ff4a354
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grub2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
index 9d0760b0e267..78c0c514dad6 100644
--- a/pkgs/by-name/gr/grub2/package.nix
+++ b/pkgs/by-name/gr/grub2/package.nix
@@ -381,6 +381,6 @@ stdenv.mkDerivation rec {
       else
         lib.platforms.gnu ++ lib.platforms.linux;
 
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ moraxyc ];
   };
 }
