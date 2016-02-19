From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] uwsgi: disable built-in yaml support
Date: Fri, 19 Feb 2016 14:13:54 +0000
Message-ID: <13125.patch.d39d87bb812f@nixpkgs.nixlore.dev>
In-Reply-To: <13125@nixpkgs.nixlore.dev>
References: <13125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13125/commits/d39d87bb812fcd63a551b207bb0c66022048aed9
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/uwsgi/nixos.ini | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/uwsgi/nixos.ini b/pkgs/servers/uwsgi/nixos.ini
index 454eb51893fc..51bc6da33f6c 100644
--- a/pkgs/servers/uwsgi/nixos.ini
+++ b/pkgs/servers/uwsgi/nixos.ini
@@ -2,4 +2,5 @@
 plugin_dir = @pluginDir@
 main_plugin = @basePlugins@
 json = true
+yaml = false
 inherit = base
