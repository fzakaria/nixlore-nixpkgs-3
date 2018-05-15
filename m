From: "Yorick" <yorick.vanpelt@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] module-list: add youtrack module to list
Date: Tue, 15 May 2018 15:35:11 +0000
Message-ID: <40555.patch.261d99351984@nixpkgs.nixlore.dev>
In-Reply-To: <40555@nixpkgs.nixlore.dev>
References: <40555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40555/commits/261d993519842a655a5532093ea840cea3ce51b7
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e6a041b90333..04881d6db369 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -650,6 +650,7 @@
   ./services/web-apps/tt-rss.nix
   ./services/web-apps/selfoss.nix
   ./services/web-apps/quassel-webserver.nix
+  ./services/web-apps/youtrack.nix
   ./services/web-servers/apache-httpd/default.nix
   ./services/web-servers/caddy.nix
   ./services/web-servers/fcgiwrap.nix
