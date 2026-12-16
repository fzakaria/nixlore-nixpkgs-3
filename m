From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.octopus_energy: 19.3.0 -> 19.4.0
Date: Wed, 16 Dec 2026 11:18:31 +0000
Message-ID: <603155.patch.a03da47dfa49@nixpkgs.nixlore.dev>
In-Reply-To: <603155@nixpkgs.nixlore.dev>
References: <603155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603155/commits/a03da47dfa496a68ad9cb05ea09a18356cd83c52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/octopus_energy/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix b/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
index e2074cb0f2bd..01532108eed4 100644
--- a/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "BottlecapDave";
   domain = "octopus_energy";
-  version = "19.3.0";
+  version = "19.4.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "HomeAssistant-OctopusEnergy";
     tag = "v${version}";
-    hash = "sha256-tDem310WessztzGNatcrYaEmV7JI1CTfjq1p0VSwLnE=";
+    hash = "sha256-Si6ykv3dZOiBm0vqZkyVQo/lxxhWrLjEeQD9Rd95mpo=";
   };
 
   dependencies = [ pydantic ];
