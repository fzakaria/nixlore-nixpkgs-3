From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrum-ltc: remove asymmetric from maintainers
Date: Mon, 16 Sep 2019 15:45:40 +0000
Message-ID: <68924.patch.11d71d18f697@nixpkgs.nixlore.dev>
In-Reply-To: <68924@nixpkgs.nixlore.dev>
References: <68924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68924/commits/11d71d18f6974918160846c93aabd445e40f5cd9
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not using the application anymore.
---
 pkgs/applications/misc/electrum/ltc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/electrum/ltc.nix b/pkgs/applications/misc/electrum/ltc.nix
index 0a28efbc28cd..88f44c6cc853 100644
--- a/pkgs/applications/misc/electrum/ltc.nix
+++ b/pkgs/applications/misc/electrum/ltc.nix
@@ -51,7 +51,7 @@ python3Packages.buildPythonApplication rec {
     homepage = https://electrum-ltc.org/;
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ asymmetric ];
+    maintainers = with maintainers; [ ];
   };
 }
 
