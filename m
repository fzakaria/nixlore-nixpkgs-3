From: "Bram" <bram.hoendervangers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix version tag
Date: Fri, 28 Feb 2020 17:12:06 +0000
Message-ID: <81306.patch.a80f8d47dc2f@nixpkgs.nixlore.dev>
In-Reply-To: <81306@nixpkgs.nixlore.dev>
References: <81306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81306/commits/a80f8d47dc2ff10755563a967583eb3789d2b5f8
X-GitHub-Login: bram209
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/lock-effects.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/sway/lock-effects.nix b/pkgs/applications/window-managers/sway/lock-effects.nix
index a335406fb8c0..1cd0cd9b60e6 100644
--- a/pkgs/applications/window-managers/sway/lock-effects.nix
+++ b/pkgs/applications/window-managers/sway/lock-effects.nix
@@ -5,7 +5,7 @@
 
 stdenv.mkDerivation rec {
   pname = "swaylock-effects";
-  version = "1.6.0";
+  version = "1.6-0";
 
   src = fetchFromGitHub {
     owner = "mortie";
