From: "Andrew Burkett" <burkett.andrew@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bittorrentsync: fix url on 16.03
Date: Thu, 05 May 2016 22:20:48 +0000
Message-ID: <15250.patch.ae183bd0d74e@nixpkgs.nixlore.dev>
In-Reply-To: <15250@nixpkgs.nixlore.dev>
References: <15250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15250/commits/ae183bd0d74e277a59d311ca3fd95f097e6fd4f3
X-GitHub-Login: drewkett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/bittorrentsync/2.0.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/bittorrentsync/2.0.x.nix b/pkgs/applications/networking/bittorrentsync/2.0.x.nix
index 4f9c7ebf3332..89f5ca21a92e 100644
--- a/pkgs/applications/networking/bittorrentsync/2.0.x.nix
+++ b/pkgs/applications/networking/bittorrentsync/2.0.x.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   version = "2.3.3";
 
   src  = fetchurl {
-    url  = "https://download-cdn.getsyncapp.com/${version}/linux-${arch}/BitTorrent-Sync_${arch}.tar.gz";
+    url  = "https://download-cdn.getsync.com/${version}/linux-${arch}/BitTorrent-Sync_${arch}.tar.gz";
     inherit sha256;
   };
 
