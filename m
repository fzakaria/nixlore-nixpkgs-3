From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] asterisk: add maintainer
Date: Thu, 02 Feb 2017 01:04:39 +0000
Message-ID: <22358.patch.59fd1c802ea1@nixpkgs.nixlore.dev>
In-Reply-To: <22358@nixpkgs.nixlore.dev>
References: <22358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22358/commits/59fd1c802ea1f45c83f186f6517ed319229cce18
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix               | 1 +
 pkgs/servers/asterisk/default.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index fdf57f92f0ee..4672dc59d431 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -519,6 +519,7 @@
   wyvie = "Elijah Rum <elijahrum@gmail.com>";
   yarr = "Dmitry V. <savraz@gmail.com>";
   yochai = "Yochai <yochai@titat.info>";
+  yorickvp = "Yorick van Pelt <yorickvanpelt@gmail.com>";
   yurrriq = "Eric Bailey <eric@ericb.me>";
   z77z = "Marco Maggesi <maggesi@math.unifi.it>";
   zagy = "Christian Zagrodnick <cz@flyingcircus.io>";
diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
index 30e137205c21..ff64e83820f7 100644
--- a/pkgs/servers/asterisk/default.nix
+++ b/pkgs/servers/asterisk/default.nix
@@ -62,7 +62,7 @@ let
       description = "Software implementation of a telephone private branch exchange (PBX)";
       homepage = http://www.asterisk.org/;
       license = licenses.gpl2;
-      maintainers = with maintainers; [ auntie DerTim1 ];
+      maintainers = with maintainers; [ auntie DerTim1 yorickvp ];
     };
   };
 
