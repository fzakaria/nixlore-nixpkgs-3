From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass-hibp: 1.17.6 -> 1.17.8
Date: Thu, 17 Dec 2026 14:28:38 +0000
Message-ID: <603788.patch.d577dab423f9@nixpkgs.nixlore.dev>
In-Reply-To: <603788@nixpkgs.nixlore.dev>
References: <603788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603788/commits/d577dab423f9cb7e0c942410fe90fc9a7cb3e234
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-hibp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass-hibp/package.nix b/pkgs/by-name/go/gopass-hibp/package.nix
index 378fa3e748c2..904e28d0cc2d 100644
--- a/pkgs/by-name/go/gopass-hibp/package.nix
+++ b/pkgs/by-name/go/gopass-hibp/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gopass-hibp";
-  version = "1.17.6";
+  version = "1.17.8";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-hibp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IL2PiBjFj/GqM+U90NfjdhFgC1Esphp02EQMld5OPzQ=";
+    hash = "sha256-G0wMqrFguYJrlpdDPzDgn5StDkvfY5pGXJOEsAkGrq8=";
   };
 
-  vendorHash = "sha256-4HVY/AozAujBP15VQq5D3cz9jKuRmW3bgpLTpHQW3To=";
+  vendorHash = "sha256-CnhuvV1AbHXro2bfXztuWbg77w3bgYYmpC44clh5Rao=";
 
   subPackages = [ "." ];
 
