From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv-handler: 0.4.2 -> 0.4.3
Date: Sat, 26 Dec 2026 02:03:20 +0000
Message-ID: <607472.patch.f57c6e0b7c0e@nixpkgs.nixlore.dev>
In-Reply-To: <607472@nixpkgs.nixlore.dev>
References: <607472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607472/commits/f57c6e0b7c0ec494596a0e5a24471d6ff8f4befb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv-handler/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv-handler/package.nix b/pkgs/by-name/mp/mpv-handler/package.nix
index 3c9190cec791..a2086402b5f5 100644
--- a/pkgs/by-name/mp/mpv-handler/package.nix
+++ b/pkgs/by-name/mp/mpv-handler/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mpv-handler";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "akiirui";
     repo = "mpv-handler";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QoctjneJA7CdXqGm0ylAh9w6611vv2PD1fzS0exag5A=";
+    hash = "sha256-XlrHMAvckSO1Zh7Q3gJt+XK5C9IgAbc/Wksbwxj3Amg=";
   };
 
-  cargoHash = "sha256-gKDkDLTLzC53obDd7pORsqP6DhORTbx6tvQ4jq61znQ=";
+  cargoHash = "sha256-PAMMjX6MTcM4kIKWc6W3R1XCBB82lZQRfjvLwYb/mKg=";
 
   passthru.updateScript = nix-update-script { };
 
