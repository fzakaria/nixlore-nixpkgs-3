From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agru: 0.4.0 -> 0.4.1
Date: Sat, 26 Dec 2026 19:39:10 +0000
Message-ID: <607737.patch.f3df3c362fd8@nixpkgs.nixlore.dev>
In-Reply-To: <607737@nixpkgs.nixlore.dev>
References: <607737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607737/commits/f3df3c362fd88ce4aed544b86ca632e047843caa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agru/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ag/agru/package.nix b/pkgs/by-name/ag/agru/package.nix
index f9dc6498b83c..8c0ffb40dc22 100644
--- a/pkgs/by-name/ag/agru/package.nix
+++ b/pkgs/by-name/ag/agru/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "agru";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "etkecc";
     repo = "agru";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-aE2DlJKq2xEvgXAjQTzYRQZbFw11uTWZqVeNL9xWG0Y=";
+    hash = "sha256-WIEw4d1WnH8XNfNhSktEJsZ8DcQoK9yhzTwEoXK6qPI=";
   };
 
   vendorHash = null;
