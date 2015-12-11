From: "Svein Ove Aas" <svein.ove@aas.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi:Update download location; the binaries moved
Date: Fri, 11 Dec 2015 03:26:46 +0000
Message-ID: <11621.patch.75dbf02d8593@nixpkgs.nixlore.dev>
In-Reply-To: <11621@nixpkgs.nixlore.dev>
References: <11621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11621/commits/75dbf02d85933e676eee6a49045a8e8b489ac075
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unifi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index 8fab18c434e4..5e647f90de19 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "4.7.6";
 
   src = fetchurl {
-    url = "http://dl.ubnt.com/unifi/${version}/UniFi.unix.zip";
+    url = "https://www.ubnt.com/downloads/unifi/${version}/UniFi.unix.zip";
     sha256 = "0xinrxcbd5gb2jgcvrx3jcslad0f19qrbjzkiir9zjq59sn68gfn";
   };
 
