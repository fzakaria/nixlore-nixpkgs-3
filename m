From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] typo
Date: Mon, 09 May 2016 09:36:00 +0000
Message-ID: <15317.patch.574553a1f9e6@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/574553a1f9e6a8158e1bc08e408509e6bf9c568e
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/services/sensu/client.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/flyingcircus/services/sensu/client.nix b/nixos/modules/flyingcircus/services/sensu/client.nix
index b99c0aa6e5e8..8ea33d0d3f80 100644
--- a/nixos/modules/flyingcircus/services/sensu/client.nix
+++ b/nixos/modules/flyingcircus/services/sensu/client.nix
@@ -153,7 +153,7 @@ in {
     flyingcircus.services.sensu-client.checks = {
       load = {
         notification = "Load is too high";
-        command =  "check_load -r -w 0.8,0.8  ,0.8 -c 2,2,2";
+        command =  "check_load -r -w 0.8,0.8,0.8 -c 2,2,2";
         interval = 10;
       };
       swap = {
