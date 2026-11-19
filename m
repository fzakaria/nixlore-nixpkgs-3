From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iroh-dns-server: 1.4.1 -> 1.7.0
Date: Thu, 19 Nov 2026 07:53:22 +0000
Message-ID: <590269.patch.fd6824efbcc1@nixpkgs.nixlore.dev>
In-Reply-To: <590269@nixpkgs.nixlore.dev>
References: <590269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590269/commits/fd6824efbcc148f7ec702a133e8311b24db28c36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/iroh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/iroh/default.nix b/pkgs/tools/networking/iroh/default.nix
index 3a51b237e0cb..c39f4c08422b 100644
--- a/pkgs/tools/networking/iroh/default.nix
+++ b/pkgs/tools/networking/iroh/default.nix
@@ -12,16 +12,16 @@ let
     }:
     rustPlatform.buildRustPackage rec {
       pname = name;
-      version = "1.4.1";
+      version = "1.7.0";
 
       src = fetchFromGitHub {
         owner = "n0-computer";
         repo = "iroh";
         rev = "v${version}";
-        hash = "sha256-9DuN44SKqVePErWDJ3ELwgwvDbVkKG6wZTFNsipCaVA=";
+        hash = "sha256-59uaVAWO6EAEYxgiVOiUHp8CEA/vdWSnqanfqcLdmg8=";
       };
 
-      cargoHash = "sha256-j6+ewPmutDpxm1ESjvMu2l61ijmbla2W/n/tqJcGQJU=";
+      cargoHash = "sha256-HJWIGn15PG5gVCNJAorL7da9LnUFZkNEThMl9TuVwlU=";
 
       buildFeatures = cargoFeatures;
       cargoBuildFlags = [
