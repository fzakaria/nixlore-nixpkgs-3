From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] lib: Unbreak pogoplug example platform
Date: Tue, 05 Dec 2017 22:44:56 +0000
Message-ID: <32361.patch.c8d435476d85@nixpkgs.nixlore.dev>
In-Reply-To: <32361@nixpkgs.nixlore.dev>
References: <32361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32361/commits/c8d435476d85ddcab66d3f487332a2073f2d27e5
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vendor needed to be made valid
---
 lib/systems/examples.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 28eb29c977ac..8c567e683cb5 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -60,7 +60,7 @@ rec {
 
   pogoplug4 = rec {
     arch = "armv5tel";
-    config = "armv5tel-softfloat-linux-gnueabi";
+    config = "armv5tel-unknown-linux-gnueabi";
     float = "soft";
 
     platform = platforms.pogoplug4;
