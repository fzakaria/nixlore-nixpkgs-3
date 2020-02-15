From: "B" <32319131+btlvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] more generic platform
Date: Sat, 15 Feb 2020 20:04:45 +0000
Message-ID: <80199.patch.836fd8371612@nixpkgs.nixlore.dev>
In-Reply-To: <80199@nixpkgs.nixlore.dev>
References: <80199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80199/commits/836fd8371612051be36dde78b864dc4146024bf6
X-GitHub-Login: btlvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/tools/security/crc-reveng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/crc-reveng/default.nix b/pkgs/tools/security/crc-reveng/default.nix
index efc10803f5e8..89d3d218758a 100644
--- a/pkgs/tools/security/crc-reveng/default.nix
+++ b/pkgs/tools/security/crc-reveng/default.nix
@@ -23,6 +23,6 @@ stdenv.mkDerivation rec {
     homepage = "http://reveng.sourceforge.net/";
     maintainers = with maintainers; [ btlvr ];
     license = licenses.gpl3;
-    platforms = platforms.linux;
+    platforms = platforms.x86_64;
   };
 }
