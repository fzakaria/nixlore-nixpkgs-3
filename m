From: "Stefan Lendl" <git@stfl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-brother-hl3140cw: fix lpr source URL
Date: Fri, 01 Jan 2027 21:46:21 +0000
Message-ID: <610313.patch.2c9b7f2c53d3@nixpkgs.nixlore.dev>
In-Reply-To: <610313@nixpkgs.nixlore.dev>
References: <610313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610313/commits/2c9b7f2c53d3402a47e20ec911c5f095cd0bb9e9
X-GitHub-Login: stfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/misc/cups/drivers/hl3140cw/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/cups/drivers/hl3140cw/default.nix b/pkgs/misc/cups/drivers/hl3140cw/default.nix
index 13e801d1d480..289cac38b5c3 100644
--- a/pkgs/misc/cups/drivers/hl3140cw/default.nix
+++ b/pkgs/misc/cups/drivers/hl3140cw/default.nix
@@ -25,7 +25,7 @@ let
     hash = "sha256-NAPXVZyqeI5vpg0MkWrq0mh6Za/eOTUxziartVcu6PI=";
   };
   lprdeb = fetchurl {
-    url = "https://support.brother.com/g/b/files/dlf/dlf007068/hl3140cwlpr-1.1.2-1.i386.deb";
+    url = "https://download.brother.com/welcome/dlf007068/hl3140cwlpr-1.1.2-1.i386.deb";
     hash = "sha256-YB85K1LtcID3G3gBgYI7uPar/QWRFGtFK6HyPiH5+GU=";
   };
 in
