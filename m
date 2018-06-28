From: "Gavin Rogers" <gavin.rogers@holo.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] Cleanup: remove line left over from template
Date: Thu, 28 Jun 2018 12:11:08 +0000
Message-ID: <42725.patch.23660e3c0784@nixpkgs.nixlore.dev>
In-Reply-To: <42725@nixpkgs.nixlore.dev>
References: <42725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42725/commits/23660e3c0784fc24879a775064fa157d66e83ed7
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per @Mic92: can be removed
---
 pkgs/servers/holochain-go/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/holochain-go/default.nix b/pkgs/servers/holochain-go/default.nix
index 21123e824f06..0a3b8a8c9531 100644
--- a/pkgs/servers/holochain-go/default.nix
+++ b/pkgs/servers/holochain-go/default.nix
@@ -16,7 +16,6 @@ buildGoPackage rec {
 
   goDeps = ./deps.nix;
 
-  # TODO: add metadata https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
   meta = {
     description = "core implementation of validating DHT dApps in go";
     longDescription = "Holographic storage for distributed applications -- a validating monotonic DHT backed by authoritative hashchains for data provenance";
