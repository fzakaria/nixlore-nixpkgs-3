From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] cosmic-ext-applet-sysinfo: 0-unstable-2026-12-15 -> 0-unstable-2026-12-26
Date: Fri, 28 Aug 2026 20:55:47 +0000
Message-ID: <557507.patch.c1e1f87b7918@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/c1e1f87b7918626808fa1e7d293fa793201568fc
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
index 0fc54dd08d64..c781c18dd5d4 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-sysinfo/package.nix
@@ -10,13 +10,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "cosmic-ext-applet-sysinfo";
-  version = "0-unstable-2026-12-15";
+  version = "0-unstable-2026-12-26";
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
     repo = "cosmic-ext-applet-sysinfo";
-    rev = "0182fec1d57e8a45cd2a99339ba0f103ee51bad0";
-    hash = "sha256-eKhvo/qsmkxM9NCVn7aMSv3uojY+RuCnU0UuhBFArRU=";
+    rev = "45e18c90b29bdc3042f376759318d8c913cfa8aa";
+    hash = "sha256-t2dHxyemn6CT5JJG8+d+buzPrUyHp0vmUIy7+XiFaDE=";
   };
 
   cargoHash = "sha256-eA+qwL09F03IpRaY7JCcs2ozHR+Mm2UEdbfZFInpgzc=";
