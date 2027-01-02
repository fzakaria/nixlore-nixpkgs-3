From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] sish: 4.2.0 -> 4.2.1
Date: Sat, 02 Jan 2027 14:11:03 +0000
Message-ID: <610635.patch.e98d4552ad19@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/e98d4552ad19213d8dc0f160c697203c401e6f53
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/antoniomika/sish/compare/v4.2.0...v4.2.1

Changelog: https://github.com/antoniomika/sish/releases/tag/v4.2.1
---
 pkgs/by-name/si/sish/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sish/package.nix b/pkgs/by-name/si/sish/package.nix
index 604b33a11e41..02759280bdf4 100644
--- a/pkgs/by-name/si/sish/package.nix
+++ b/pkgs/by-name/si/sish/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "sish";
-  version = "4.2.0";
+  version = "4.2.1";
 
   src = fetchFromGitHub {
     owner = "antoniomika";
     repo = "sish";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jq7d9QliUSbyY+Pgi+GxXM+nc9s4uWCsGImmgBx1lk4=";
+    hash = "sha256-qBWpTrm5vMrulOn4sVLO/H3/6mnp7AZXyYUt24xC640=";
   };
 
   vendorHash = "sha256-chGg3CosS0P1I/wu+cNu0FCwkeftTUj1xckJ1eU1f84=";
