From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/awstats: add missing description to extraConfig option
Date: Fri, 27 Dec 2019 13:17:29 +0000
Message-ID: <76575.patch.6fb203996e5b@nixpkgs.nixlore.dev>
In-Reply-To: <76575@nixpkgs.nixlore.dev>
References: <76575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76575/commits/6fb203996e5bb09aa121d9ad0f04c17472820e07
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/awstats.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/logging/awstats.nix b/nixos/modules/services/logging/awstats.nix
index d51c9a5cffab..5939d7808f7f 100644
--- a/nixos/modules/services/logging/awstats.nix
+++ b/nixos/modules/services/logging/awstats.nix
@@ -65,6 +65,7 @@ let
             "ValidHTTPCodes" = "404";
           }
         '';
+        description = "Extra configuration to be appendend to awstats.\${name}.conf.";
       };
 
       webService = {
