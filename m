From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] obs-studio-plugins.obs-aitum-stream-suite: 1.2.6 -> 1.2.7
Date: Wed, 30 Dec 2026 15:32:00 +0000
Message-ID: <609475.patch.f2cd43c3a913@nixpkgs.nixlore.dev>
In-Reply-To: <609475@nixpkgs.nixlore.dev>
References: <609475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609475/commits/f2cd43c3a91367f5c464066eb570776e2b25d0f3
X-GitHub-Login: dstark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-aitum-stream-suite/package.nix                | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-aitum-stream-suite/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-aitum-stream-suite/package.nix
index 831d5947ea5f..f949fa9eacf4 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-aitum-stream-suite/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-aitum-stream-suite/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-aitum-stream-suite";
-  version = "1.2.6";
+  version = "1.2.7";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Aitum";
     repo = "obs-aitum-stream-suite";
     tag = finalAttrs.version;
-    hash = "sha256-d+fOj3LGKRlqK3gGZ8qrdVl3uaIC3ViGedUfs7VlsFQ=";
+    hash = "sha256-jIdqrLqXA9IKn0x5H6qSc2XMVgTmiP5aT9Q1VPg15E4=";
   };
 
   nativeBuildInputs = [ cmake ];
