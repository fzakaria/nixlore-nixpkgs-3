From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashmq: 1.27.4 -> 1.27.5
Date: Mon, 28 Dec 2026 23:40:28 +0000
Message-ID: <608728.patch.10e921a34095@nixpkgs.nixlore.dev>
In-Reply-To: <608728@nixpkgs.nixlore.dev>
References: <608728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608728/commits/10e921a34095c76547500dc33c35611d376e164c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flashmq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flashmq/package.nix b/pkgs/by-name/fl/flashmq/package.nix
index d8b2fb54001b..ce69a199653b 100644
--- a/pkgs/by-name/fl/flashmq/package.nix
+++ b/pkgs/by-name/fl/flashmq/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flashmq";
-  version = "1.27.4";
+  version = "1.27.5";
 
   src = fetchFromGitHub {
     owner = "halfgaar";
     repo = "FlashMQ";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-es7o90gmNEO9TQPKd3vEC7xJMnt/XLmviPety9v+0IY=";
+    hash = "sha256-hOLzCFl6koQEdTljTZUcOHsd9bGc2pe8oraeqqTUX9k=";
   };
 
   nativeBuildInputs = [
