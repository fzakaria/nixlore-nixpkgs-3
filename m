From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/54] home-assistant-custom-components.amshan: 2024.12.0 -> 2026.12.4
Date: Sat, 19 Dec 2026 22:24:26 +0000
Message-ID: <604828.patch.a7f2220336c3@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/a7f2220336c370804bd84c001180df9d74771266
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222426.3extDRBBHt5MApW7ZqyseIXwSmaFxsOsQ6TF4muXtoM@z>

Diff: https://github.com/toreamun/amshan-homeassistant/compare/2024.12.0...2026.12.4
---
 .../home-assistant/custom-components/amshan/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/amshan/package.nix b/pkgs/servers/home-assistant/custom-components/amshan/package.nix
index 60e55f3edad7..167db4acf1a1 100644
--- a/pkgs/servers/home-assistant/custom-components/amshan/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/amshan/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "toreamun";
   domain = "amshan";
-  version = "2024.12.0";
+  version = "2026.12.4";
 
   src = fetchFromGitHub {
     owner = "toreamun";
     repo = "amshan-homeassistant";
     tag = version;
-    hash = "sha256-L7TGdUjDvIRP9dHIkng9GYwilmRzhGbUK6ivx8PVtQ4=";
+    hash = "sha256-5tSr+5Rn2MiDPa7ximuvs0LgBtKoEojc5qh1O1eKcwY=";
   };
 
   dependencies = [
