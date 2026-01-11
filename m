From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] cosmic-ext-applet-sysinfo: 0-unstable-2026-11-27 -> 0-unstable-2026-12-15
Date: Sun, 11 Jan 2026 05:17:26 +0000
Message-ID: <478929.patch.4ea64bfdb60a@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/4ea64bfdb60a1e2f06214c4c0d34e860abb15243
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
index 350117f2dbb5..0fc54dd08d64 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
@@ -10,13 +10,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "cosmic-ext-applet-sysinfo";
-  version = "0-unstable-2026-11-27";
+  version = "0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
     repo = "cosmic-ext-applet-sysinfo";
-    rev = "63a524754dfaa563e9a982bb7c0a2661e7cefad5";
-    hash = "sha256-842MYnuwp2ADNs+ytdNgsRGQFpDTlBZLi85aNW/mJnk=";
+    rev = "0182fec1d57e8a45cd2a99339ba0f103ee51bad0";
+    hash = "sha256-eKhvo/qsmkxM9NCVn7aMSv3uojY+RuCnU0UuhBFArRU=";
   };
 
   cargoHash = "sha256-eA+qwL09F03IpRaY7JCcs2ozHR+Mm2UEdbfZFInpgzc=";
