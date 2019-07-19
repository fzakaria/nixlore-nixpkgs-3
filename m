From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] patch missing include
Date: Fri, 19 Jul 2019 10:12:19 +0000
Message-ID: <65069.patch.8d7a40c2a09a@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069/commits/8d7a40c2a09a541916bb10f27eb9557414055780
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 cndrvcups-capt-2.71/statusui/src/ppapdata.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/cndrvcups-capt-2.71/statusui/src/ppapdata.c b/cndrvcups-capt-2.71/statusui/src/ppapdata.c
index 980e4e1e70f0..4e1c65808470 100644
--- a/cndrvcups-capt-2.71/statusui/src/ppapdata.c
+++ b/cndrvcups-capt-2.71/statusui/src/ppapdata.c
@@ -23,6 +23,7 @@
 #include <string.h>
 
 #include <cups/cups.h>
+#include <cups/ppd.h>
 #include "uimain.h"
 #include "cnsktmodule.h"
 
