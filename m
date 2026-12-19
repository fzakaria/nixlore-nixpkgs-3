From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/50] home-assistant-custom-components.battery_notes: 3.9.1 -> 3.10.0
Date: Sat, 19 Dec 2026 22:23:57 +0000
Message-ID: <604828.patch.a90cf70eadea@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/a90cf70eadea6efe5d84fbae741066157499b5e5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222357.oqLyRlmg3Ibjeg3m2So9qTbZwp0xr-oTD50ZBN20abs@z>

Diff: https://github.com/andrew-codechimp/HA-Battery-Notes/compare/3.9.1...3.10.0

Changelog: https://github.com/andrew-codechimp/HA-Battery-Notes/releases/tag/3.10.0
---
 .../custom-components/battery_notes/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
index 49d37dc38e81..0d02d66a91e2 100644
--- a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "andrew-codechimp";
   domain = "battery_notes";
-  version = "3.9.1";
+  version = "3.10.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "HA-Battery-Notes";
     tag = version;
-    hash = "sha256-ORQrJNeYQPQMF03nsmVxXwAT3TMn/DMDMcam3m/oM8w=";
+    hash = "sha256-y0dU1aYkPrhtaFDpC8YlrOaTxsOHeGv1Hs+OCxOuSxE=";
   };
 
   # has no tests
