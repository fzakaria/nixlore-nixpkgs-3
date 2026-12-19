From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openrgb-with-all-plugins: add openrgb-plugin-visualmap
Date: Sat, 19 Dec 2026 13:09:34 +0000
Message-ID: <604648.patch.83ba565953da@nixpkgs.nixlore.dev>
In-Reply-To: <604648@nixpkgs.nixlore.dev>
References: <604648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604648/commits/83ba565953daf3887c58b688c9a7d3bfb55677b4
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 399c3cb87b32..9cd56c0c9022 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2270,6 +2270,7 @@ with pkgs;
   openrgb-with-all-plugins = openrgb.withPlugins [
     openrgb-plugin-effects
     openrgb-plugin-hardwaresync
+    openrgb-plugin-visualmap
   ];
 
   openscadPackages = lib.recurseIntoAttrs (callPackage ../top-level/openscad-packages.nix { });
