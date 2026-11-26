From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runn: 1.11.1 -> 1.12.0
Date: Thu, 26 Nov 2026 21:07:22 +0000
Message-ID: <593845.patch.93a96838ebe7@nixpkgs.nixlore.dev>
In-Reply-To: <593845@nixpkgs.nixlore.dev>
References: <593845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593845/commits/93a96838ebe726f71c5802fb8445165e06d2395a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/runn/package.nix b/pkgs/by-name/ru/runn/package.nix
index 1587a9f56ba5..699c49b2d7be 100644
--- a/pkgs/by-name/ru/runn/package.nix
+++ b/pkgs/by-name/ru/runn/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "runn";
-  version = "1.11.1";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "k1LoW";
     repo = "runn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UKqjPNZmljzWlM6/vgXcUAhe9ggd46WprwvBhYpagj0=";
+    hash = "sha256-Jnf/Z+Fdu8G2z+IqkiL9Jgsat6q2h1mBbqoZvMxy6ww=";
   };
 
-  vendorHash = "sha256-yrrn3/NcH35L9u56XWbGRKaHCQv8hIFhoULAZKFzR6w=";
+  vendorHash = "sha256-yO/2obKNkzNck23H5wcawcDORtlVoM77NJ+QVvA3xO8=";
 
   subPackages = [ "cmd/runn" ];
 
