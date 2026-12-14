From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.sensi: 2.3.0 -> 2.3.1
Date: Mon, 14 Dec 2026 11:52:13 +0000
Message-ID: <602293.patch.c2db3a82f168@nixpkgs.nixlore.dev>
In-Reply-To: <602293@nixpkgs.nixlore.dev>
References: <602293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602293/commits/c2db3a82f1684284fcb999e5e6f424cdcb3e40f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
