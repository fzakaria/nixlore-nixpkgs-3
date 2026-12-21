From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libiec61850: 1.6.2.1 -> 1.6.3
Date: Mon, 21 Dec 2026 07:38:12 +0000
Message-ID: <605369.patch.9e420b084400@nixpkgs.nixlore.dev>
In-Reply-To: <605369@nixpkgs.nixlore.dev>
References: <605369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605369/commits/9e420b0844000f18fd16439c9f4b9c574d27d35d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libiec61850/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libiec61850/package.nix b/pkgs/by-name/li/libiec61850/package.nix
index b432893954df..0c4ac3036e91 100644
--- a/pkgs/by-name/li/libiec61850/package.nix
+++ b/pkgs/by-name/li/libiec61850/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libiec61850";
-  version = "1.6.2.1";
+  version = "1.6.3";
 
   src = fetchFromGitHub {
     owner = "mz-automation";
     repo = "libiec61850";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jahJ08qOfw3V57gxRSK5fX5MszgKXQVjtDvBPGf776E=";
+    hash = "sha256-2P+u9++XzwZ/U9pndFcc7MPDdOXSAwXOYIBBw3pmEB8=";
   };
 
   separateDebugInfo = true;
