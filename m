From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openrgb-with-all-plugins: add openrgb-plugin-visualmap
Date: Sun, 20 Dec 2026 21:14:04 +0000
Message-ID: <605216.patch.72e06d8d30d7@nixpkgs.nixlore.dev>
In-Reply-To: <605216@nixpkgs.nixlore.dev>
References: <605216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605216/commits/72e06d8d30d786891f14511f9c48ac0029e307e6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c4e0565b09d1e8c0e9c6b4fc55e036bc1a65e96d)
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 040c1562741a..00e98329db47 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2315,6 +2315,7 @@ with pkgs;
   openrgb-with-all-plugins = openrgb.withPlugins [
     openrgb-plugin-effects
     openrgb-plugin-hardwaresync
+    openrgb-plugin-visualmap
   ];
 
   openscadPackages = lib.recurseIntoAttrs (callPackage ../top-level/openscad-packages.nix { });
