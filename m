From: =?utf-8?q?Johannes_L=C3=B6tzsch?= <github@johannesloetzsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fixed typo
Date: Sat, 31 Mar 2018 21:34:14 +0000
Message-ID: <38259.patch.a0fb6edc62fa@nixpkgs.nixlore.dev>
In-Reply-To: <38259@nixpkgs.nixlore.dev>
References: <38259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38259/commits/a0fb6edc62fae1af0b294630f06cd6f6fe39b2a8
X-GitHub-Login: johannesloetzsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/plugins/default.nix b/pkgs/servers/monitoring/plugins/default.nix
index 808257ca121f..a0f7341571ce 100644
--- a/pkgs/servers/monitoring/plugins/default.nix
+++ b/pkgs/servers/monitoring/plugins/default.nix
@@ -62,7 +62,7 @@ _EOF
   '';
 
   meta = {
-    description = "Official monitoring plugins for Nagios/Ichinga/Sensu and others.";
+    description = "Official monitoring plugins for Nagios/Icinga/Sensu and others.";
     homepage    = https://www.monitoring-plugins.org;
     license     = licenses.gpl2;
     platforms   = platforms.linux;
