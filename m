From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wifi-qr: fix hash after upstream re-tagged v0.5
Date: Wed, 16 Dec 2026 13:17:21 +0000
Message-ID: <603196.patch.26b6cdd3a6ab@nixpkgs.nixlore.dev>
In-Reply-To: <603196@nixpkgs.nixlore.dev>
References: <603196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603196/commits/26b6cdd3a6abfdddd99f9b74217ead690f8ce1dd
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/wi/wifi-qr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wifi-qr/package.nix b/pkgs/by-name/wi/wifi-qr/package.nix
index 2af7bd04693c..ee5f474463bf 100644
--- a/pkgs/by-name/wi/wifi-qr/package.nix
+++ b/pkgs/by-name/wi/wifi-qr/package.nix
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "kokoye2007";
     repo = "wifi-qr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lwQWAPoS+NWCXrG40yjNsp90TiGFp9fJiszV2iaykRQ=";
+    hash = "sha256-CdWTcijTJ8J/mnbExx2+YZFAeqfefiIpavYsNQRUUFQ=";
   };
 
   buildInputs = [
