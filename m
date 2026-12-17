From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] museum: 1.3.71 -> 1.3.72
Date: Thu, 17 Dec 2026 23:49:55 +0000
Message-ID: <604004.patch.ad528e4d8295@nixpkgs.nixlore.dev>
In-Reply-To: <604004@nixpkgs.nixlore.dev>
References: <604004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604004/commits/ad528e4d829588aaab16218d116a3cb6b5e6676c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/museum/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
index e23c1197cb0a..de3964c5dc9b 100644
--- a/pkgs/by-name/mu/museum/package.nix
+++ b/pkgs/by-name/mu/museum/package.nix
@@ -10,14 +10,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "museum";
-  version = "1.3.71";
+  version = "1.3.72";
 
   src = fetchFromGitHub {
     owner = "ente";
     repo = "ente";
     sparseCheckout = [ "server" ];
     tag = "photos-v${finalAttrs.version}";
-    hash = "sha256-TmETapp6fg+ZGz87+K+uGEoQsF54FIULH1B8nEc3Qug=";
+    hash = "sha256-8rohjysWILXjZkaQDa136Y1qyPBGoJU2wJMxyJDrq7o=";
   };
 
   vendorHash = "sha256-FxQ+3q5YKObY1ttz1hsKTZD9Lm3VU1YZHlrvyLQV5C4=";
