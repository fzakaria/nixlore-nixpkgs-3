From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-sysinfo: 0-unstable-2026-11-27 -> 0-unstable-2026-12-15
Date: Sun, 20 Dec 2026 09:03:42 +0000
Message-ID: <604991.patch.f4f1d9aaf955@nixpkgs.nixlore.dev>
In-Reply-To: <604991@nixpkgs.nixlore.dev>
References: <604991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604991/commits/f4f1d9aaf9553e7e556bd6e8c9f60a9737fbe395
X-GitHub-Login: r-ryantm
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
