From: "Mike Cooper" <github@elem.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in pulseaudio.nix
Date: Thu, 26 Jan 2017 18:02:22 +0000
Message-ID: <22178.patch.eb8b7e7f1ed3@nixpkgs.nixlore.dev>
In-Reply-To: <22178@nixpkgs.nixlore.dev>
References: <22178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22178/commits/eb8b7e7f1ed3d668f433c952749798a9f750fe14
X-GitHub-Login: mythmon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/pulseaudio.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index d5cb4fce0f9d..eee8db376c84 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -108,7 +108,7 @@ in {
         type = types.bool;
         default = false;
         description = ''
-          Whether to include the 32-bit pulseaudio libraries in the systemn or not.
+          Whether to include the 32-bit pulseaudio libraries in the system or not.
           This is only useful on 64-bit systems and currently limited to x86_64-linux.
         '';
       };
