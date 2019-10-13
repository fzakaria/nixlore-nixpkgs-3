From: "MDeltaX" <github@koenigmaximilian.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/networking/instant-messengers/ripcord/default.nix
Date: Sun, 13 Oct 2019 01:26:10 +0000
Message-ID: <71066.patch.9617cbdeb092@nixpkgs.nixlore.dev>
In-Reply-To: <71066@nixpkgs.nixlore.dev>
References: <71066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71066/commits/9617cbdeb09222aee5d689928b1500f36afd0198
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Alex Rice <alexrice999@hotmail.co.uk>
---
 .../networking/instant-messengers/ripcord/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
index 9a7529e34bf1..0ef3c88545f0 100644
--- a/pkgs/applications/networking/instant-messengers/ripcord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
@@ -6,7 +6,7 @@ let
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "https://cancel.fm/dl/${pname}-${version}-x86_64.AppImage";
+    url = "https://cancel.fm/dl/${name}-x86_64.AppImage";
     sha256 = "19nv5pq8643l57hr5bdgn84rrw3ak2p9s16gr202nvi62flnl44p";
   };
 
