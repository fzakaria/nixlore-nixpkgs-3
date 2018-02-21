From: "Alexander Krupenkin" <mail@akru.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] parity: set linux platforms
Date: Wed, 21 Feb 2018 09:17:16 +0000
Message-ID: <35263.patch.bbea9ff3192d@nixpkgs.nixlore.dev>
In-Reply-To: <35263@nixpkgs.nixlore.dev>
References: <35263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35263/commits/bbea9ff3192d8ce1bb4253dea6aae1f51f1c5cd5
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/parity/parity.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/altcoins/parity/parity.nix b/pkgs/applications/altcoins/parity/parity.nix
index 5c208aae1477..9c9d1d4293e0 100644
--- a/pkgs/applications/altcoins/parity/parity.nix
+++ b/pkgs/applications/altcoins/parity/parity.nix
@@ -33,5 +33,6 @@ rustPlatform.buildRustPackage rec {
     homepage = http://parity.io;
     license = licenses.gpl3;
     maintainers = [ maintainers.akru ];
+    platforms = platforms.linux;
   };
 }
