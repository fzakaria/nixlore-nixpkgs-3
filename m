From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] vimPlugins.carderne-pi-nvim: 0.2.8 -> 0.2.9
Date: Mon, 14 Dec 2026 17:15:55 +0000
Message-ID: <602402.patch.f0198f53ab0a@nixpkgs.nixlore.dev>
In-Reply-To: <602402@nixpkgs.nixlore.dev>
References: <602402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602402/commits/f0198f53ab0abb20abc0a25c5219685e0c2b4353
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/carderne/pi-nvim/tree/v0.2.9
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 675404fe1586..960f80646b76 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -2353,12 +2353,12 @@ final: prev: {
 
   carderne-pi-nvim = buildVimPlugin {
     pname = "carderne-pi-nvim";
-    version = "0.2.8";
+    version = "0.2.9";
     src = fetchFromGitHub {
       owner = "carderne";
       repo = "pi-nvim";
-      tag = "v0.2.8";
-      hash = "sha256-jHo35cMmzHhmpg4+3Iazm2ViHwaf+qI4M6ly6iRZOUs=";
+      tag = "v0.2.9";
+      hash = "sha256-tLca+Vx7+Du1fL+Y1YyBS/F1b17l+Ft8p1/CrSyfSMk=";
     };
     meta.homepage = "https://github.com/carderne/pi-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
