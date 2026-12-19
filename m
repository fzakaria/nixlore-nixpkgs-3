From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] sish: 4.1.2 -> 4.2.0
Date: Sat, 19 Dec 2026 09:40:08 +0000
Message-ID: <604580.patch.d9e9f267bd23@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/d9e9f267bd234aab94625e14e63230597f735b99
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sish/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sish/package.nix b/pkgs/by-name/si/sish/package.nix
index 4e42e7a606be..604b33a11e41 100644
--- a/pkgs/by-name/si/sish/package.nix
+++ b/pkgs/by-name/si/sish/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "sish";
-  version = "4.1.2";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "antoniomika";
     repo = "sish";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zAa7p8ki3LrtSDD5Dl2qFRa3XbSfCjXzlmcPCt12YXE=";
+    hash = "sha256-Jq7d9QliUSbyY+Pgi+GxXM+nc9s4uWCsGImmgBx1lk4=";
   };
 
-  vendorHash = "sha256-FybINhw8wM5PIy8iJW9ESKJhqVRIVWkyFp8397Sk3ow=";
+  vendorHash = "sha256-chGg3CosS0P1I/wu+cNu0FCwkeftTUj1xckJ1eU1f84=";
 
   ldflags = [
     "-s"
