From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/50] home-assistant-custom-components.sensi: 2.3.0 -> 2.3.1
Date: Sat, 19 Dec 2026 22:24:09 +0000
Message-ID: <604828.patch.0f606be8e09d@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/0f606be8e09d5320c725b9eedd375dbf80e4d2dc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222409.Gh6i_-6y4a9OgIPJwKGg8KZw1s0g7_XYk6-tiapRqoo@z>

Diff: https://github.com/iprak/sensi/compare/v2.3.0...v2.3.1

Changelog: https://github.com/iprak/sensi/releases/tag/v2.3.1
---
 .../home-assistant/custom-components/sensi/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/sensi/package.nix b/pkgs/servers/home-assistant/custom-components/sensi/package.nix
index 2467df827cf0..832b67207cda 100644
--- a/pkgs/servers/home-assistant/custom-components/sensi/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/sensi/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "iprak";
   domain = "sensi";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     tag = "v${version}";
-    hash = "sha256-PQR77JeUCV5VsZ4gSt3rUv7Lmk3P+Q0sSwfUSr75X/s=";
+    hash = "sha256-QSl4M1kAP0BDCwAswNqgnPyrXvIJQx/JbdrZUdlSkDw=";
   };
 
   postPatch = ''
