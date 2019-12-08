From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] Test with Generic Vendor
Date: Sun, 08 Dec 2019 20:31:00 +0000
Message-ID: <75291.patch.30c941d2114f@nixpkgs.nixlore.dev>
In-Reply-To: <75291@nixpkgs.nixlore.dev>
References: <75291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75291/commits/30c941d2114f7af37bb7f36209dcb0dc25ed97d4
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index f25517e99ed6..ba20f14bb5a5 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -469,7 +469,7 @@ self: super:
           <configItem>
             <name>${name}</name>
             <description>${layout.description}</description>
-            <vendor>${layout.description}</vendor>
+            <vendor>Generic</vendor>
           </configItem>
         </model>
         .
