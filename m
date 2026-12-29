From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] air: 1.67.7 -> 1.68.0
Date: Tue, 29 Dec 2026 19:16:38 +0000
Message-ID: <609070.patch.484d654c41b6@nixpkgs.nixlore.dev>
In-Reply-To: <609070@nixpkgs.nixlore.dev>
References: <609070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609070/commits/484d654c41b6eb8a889a66a7443d9e8025705e5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/air/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/air/package.nix b/pkgs/by-name/ai/air/package.nix
index 997e323c1cb5..4cf75f8447b4 100644
--- a/pkgs/by-name/ai/air/package.nix
+++ b/pkgs/by-name/ai/air/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "air";
-  version = "1.67.7";
+  version = "1.68.0";
 
   src = fetchFromGitHub {
     owner = "air-verse";
     repo = "air";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DTPIUR5dNgFxyrFlDv+oecQ/8MIDhov/X/JirM35Pa8=";
+    hash = "sha256-vwecPnyeneezC7JKLKJSX5vE8uMbWRBVgk0xVazmt90=";
   };
 
   vendorHash = "sha256-R195hxsjWdl4XeHRpnxs/r+hORNFtyHoQRf8cKeEAiY=";
