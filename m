From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/nix/nix-store-gcs-proxy/default.nix
Date: Thu, 05 Sep 2019 13:11:35 +0000
Message-ID: <68139.patch.7286a3403e6c@nixpkgs.nixlore.dev>
In-Reply-To: <68139@nixpkgs.nixlore.dev>
References: <68139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68139/commits/7286a3403e6cc4bfc2e9a3bbb7a2995732118a65
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Florian Klink <flokli@flokli.de>
---
 pkgs/tools/nix/nix-store-gcs-proxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/nix/nix-store-gcs-proxy/default.nix b/pkgs/tools/nix/nix-store-gcs-proxy/default.nix
index c2b1d52142d5..c782607da854 100644
--- a/pkgs/tools/nix/nix-store-gcs-proxy/default.nix
+++ b/pkgs/tools/nix/nix-store-gcs-proxy/default.nix
@@ -17,7 +17,7 @@ buildGoPackage rec {
   meta = {
     description = "A HTTP nix store that proxies requests to Google Storage";
     homepage = "https://github.com/tweag/nix-store-gcs-proxy";
-    license = lib.licenses.apl2;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ zimbatm ];
   };
 }
