From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] atmos: 1.235.1 -> 1.236.0
Date: Sat, 21 Nov 2026 12:31:37 +0000
Message-ID: <591265.patch.0d620f02b81e@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/0d620f02b81ecf883a000c9e482bfc80bc483bc5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atmos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atmos/package.nix b/pkgs/by-name/at/atmos/package.nix
index a3669fb6a61a..880542858a4e 100644
--- a/pkgs/by-name/at/atmos/package.nix
+++ b/pkgs/by-name/at/atmos/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "atmos";
-  version = "1.235.1";
+  version = "1.236.0";
 
   src = fetchFromGitHub {
     owner = "cloudposse";
     repo = "atmos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hfbueq85+ArRbWkt9zWdZl2S8wCUnnrP0wHbvfhRqag=";
+    hash = "sha256-cmy/tnZiMJpgTX0nv9S9aQxMUchuh2PDuVrlvRnu3d4=";
   };
 
-  vendorHash = "sha256-GBgLhRKTJdRtfdxZCKAcT0IUSjRHQKh//l5j7qe/kL8=";
+  vendorHash = "sha256-WEvV+D65X6tBIOhKWGBze4zFrglw9YiZzhXOD/1HmlU=";
 
   proxyVendor = true;
 
