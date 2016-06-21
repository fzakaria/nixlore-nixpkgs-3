From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logstash: fix examples in service file
Date: Tue, 21 Jun 2016 01:22:25 +0000
Message-ID: <16381.patch.e5fc302b1a0e@nixpkgs.nixlore.dev>
In-Reply-To: <16381@nixpkgs.nixlore.dev>
References: <16381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16381/commits/e5fc302b1a0e4bdb7d39cdbfaa8bb2533610c355
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/logstash.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/logging/logstash.nix b/nixos/modules/services/logging/logstash.nix
index e019e6c3f237..2c3016d27df8 100644
--- a/nixos/modules/services/logging/logstash.nix
+++ b/nixos/modules/services/logging/logstash.nix
@@ -105,7 +105,7 @@ in
             prune {
               whitelist_names => [
                 "type", "@timestamp", "@version",
-                "MESSAGE", "PRIORITY", "SYSLOG_FACILITY",
+                "MESSAGE", "PRIORITY", "SYSLOG_FACILITY"
               ]
             }
           }
