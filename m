From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-emoji-font: 2.26.8.72-1 -> 2.26.35.74-1
Date: Mon, 28 Dec 2026 12:29:27 +0000
Message-ID: <608451.patch.25e8eb17f7a0@nixpkgs.nixlore.dev>
In-Reply-To: <608451@nixpkgs.nixlore.dev>
References: <608451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608451/commits/25e8eb17f7a03f7dde95f76dd312941f8f46715e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsapp-emoji-font/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatsapp-emoji-font/package.nix b/pkgs/by-name/wh/whatsapp-emoji-font/package.nix
index eb0a1a257e85..b9e0ce797bf8 100644
--- a/pkgs/by-name/wh/whatsapp-emoji-font/package.nix
+++ b/pkgs/by-name/wh/whatsapp-emoji-font/package.nix
@@ -12,13 +12,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "whatsapp-emoji-linux";
-  version = "2.26.8.72-1";
+  version = "2.26.35.74-1";
 
   src = fetchFromGitHub {
     tag = version;
     owner = "dmlls";
     repo = "whatsapp-emoji-linux";
-    hash = "sha256-72qqW68kmAqm2+Z5ldWMHEJL8LXpE93A32VsmW+dbY8=";
+    hash = "sha256-VlQgVpnV2sKtPf/Ro+uyaZpmrSs9r6iJB7zl/3BG0XY=";
   };
 
   makeFlags = [
