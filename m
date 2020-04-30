From: "Ed Cragg" <ed.cragg@eipi.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/domoticz: update to use GPL3 plus license
Date: Thu, 30 Apr 2020 12:42:34 +0000
Message-ID: <86404.patch.89e5a7f31f3b@nixpkgs.nixlore.dev>
In-Reply-To: <86404@nixpkgs.nixlore.dev>
References: <86404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86404/commits/89e5a7f31f3b6f8be4041e5431c3fc3b6a085132
X-GitHub-Login: nuxeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per review comments on #86404 and [1].

[1] https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206
---
 pkgs/servers/domoticz/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/domoticz/default.nix b/pkgs/servers/domoticz/default.nix
index f7b0548972af..8b1d11ab36b3 100644
--- a/pkgs/servers/domoticz/default.nix
+++ b/pkgs/servers/domoticz/default.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
     '';
     maintainers = with maintainers; [ edcragg ];
     homepage = "https://www.domoticz.com/";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     platforms = platforms.all;
   };
 }
