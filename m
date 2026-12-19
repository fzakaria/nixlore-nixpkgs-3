From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/55] home-assistant-custom-components.planta: 1.5.0 -> 1.6.0
Date: Sat, 19 Dec 2026 22:24:08 +0000
Message-ID: <604828.patch.07e8a9561413@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/07e8a9561413b59b697d22651df1bd55f28b2441
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222408.Yej8Rq57EqLaoMeqAjve8zl0vsTTw0qb77HINhEW85s@z>

Diff: https://github.com/natekspencer/ha-planta/compare/1.5.0...1.6.0

Changelog: https://github.com/natekspencer/ha-planta/releases/tag/1.6.0
---
 .../home-assistant/custom-components/planta/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/planta/package.nix b/pkgs/servers/home-assistant/custom-components/planta/package.nix
index 9d63aa11408a..5ebf5660d97d 100644
--- a/pkgs/servers/home-assistant/custom-components/planta/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/planta/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "natekspencer";
   domain = "planta";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "ha-planta";
     tag = finalAttrs.version;
-    hash = "sha256-bU+ezWBda4IfGMIFTiW72RlVCI0X3OHr7W0qtz1Srd8=";
+    hash = "sha256-ul7FjtEd4+rLQdRohLb4JEMVMyEXttenreYcmCpUvuI=";
   };
 
   postPatch = ''
