From: "Magnetic Duck" <zenmags@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] oopsies
Date: Fri, 12 Jun 2015 13:14:31 +0000
Message-ID: <8309.patch.64a2dee9da1a@nixpkgs.nixlore.dev>
In-Reply-To: <8309@nixpkgs.nixlore.dev>
References: <8309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8309/commits/64a2dee9da1a029b82c5a62f92f2694df8cd1393
X-GitHub-Login: cgadski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/renoise/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
index 1de375f2812c..654151e9767f 100644
--- a/pkgs/applications/audio/renoise/default.nix
+++ b/pkgs/applications/audio/renoise/default.nix
@@ -29,7 +29,7 @@ let
       '';
 
       installPhase = ''
-        cd ${if demo then "Renoise_3_0_1_Demo_x86_64" else ""}
+        cd ${if demo then "Renoise_3_0_1_Demo_x86_64" else "Renoise_3_0_1_x86_64"}
 
         mkdir -p $out/
         cp -r ./Resources/* $out/
