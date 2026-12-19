From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alertmanager-gotify-bridge: 2.3.3 -> 2.3.4
Date: Sat, 19 Dec 2026 20:34:58 +0000
Message-ID: <604792.patch.016fe529709b@nixpkgs.nixlore.dev>
In-Reply-To: <604792@nixpkgs.nixlore.dev>
References: <604792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604792/commits/016fe529709b4c1ef9c998fd5848e31532404611
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alertmanager-gotify-bridge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix b/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix
index d53e3844ec1f..26f0014ab8a8 100644
--- a/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix
+++ b/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "alertmanager-gotify-bridge";
-  version = "2.3.3";
+  version = "2.3.4";
 
   src = fetchFromGitHub {
     owner = "DRuggeri";
     repo = "alertmanager_gotify_bridge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gE2S4acervLsZauhkadWTbXjrdz5VhleedgPVxvvLps=";
+    hash = "sha256-kdiSRWK3cFBSlm+gRJ/4SMJzxjbkbyK+D8JPUe7fBJA=";
   };
 
-  vendorHash = "sha256-84eYyrEnkEfl3JRQhsTympMOJ6apKEaWQMAWzkaHDXE=";
+  vendorHash = "sha256-2939m89RotruceaKbuF1X5/YeAnKUz8FUKHEZWEoTSg=";
 
   ldflags = [
     "-s"
