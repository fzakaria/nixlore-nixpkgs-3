From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-whatsapp: 26.12 -> 0.2612.0
Date: Thu, 24 Dec 2026 09:09:44 +0000
Message-ID: <606824.patch.0b0e79002ce6@nixpkgs.nixlore.dev>
In-Reply-To: <606824@nixpkgs.nixlore.dev>
References: <606824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606824/commits/0b0e79002ce64791872119f4d72816c52af831de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-whatsapp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
index f8e06b3b4c51..e96be2be26f4 100644
--- a/pkgs/by-name/ma/mautrix-whatsapp/package.nix
+++ b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "mautrix-whatsapp";
-  version = "26.12";
+  version = "0.2612.0";
   tag = "v0.2612.0";
 
   src = fetchFromGitHub {
