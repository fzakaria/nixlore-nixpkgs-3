From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greenmask: 0.3.0 -> 0.3.2
Date: Wed, 16 Dec 2026 08:30:00 +0000
Message-ID: <603104.patch.7debfc800cf5@nixpkgs.nixlore.dev>
In-Reply-To: <603104@nixpkgs.nixlore.dev>
References: <603104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603104/commits/7debfc800cf5746334db2be0a5c0ca21595871bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greenmask/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/greenmask/package.nix b/pkgs/by-name/gr/greenmask/package.nix
index 9999dc85aa61..9e9fe7249c30 100644
--- a/pkgs/by-name/gr/greenmask/package.nix
+++ b/pkgs/by-name/gr/greenmask/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "greenmask";
-  version = "0.3.0";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "GreenmaskIO";
     repo = "greenmask";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9ZJnwzgOliS/nRAMHoyzkD0ub/yyVsLYVPlpyvjPCpk=";
+    hash = "sha256-pmlBaXTswJK8x9BZG9Ds83+SpKwtOsxjobCiXHMaMbU=";
   };
 
-  vendorHash = "sha256-Ypf5xqLGcIK2AyRFIywGXGnc0CZd2DkDdVa854+yS0Y=";
+  vendorHash = "sha256-6Ysn9v8wXzhjQ/oj/w+mp4kafsU/KVjWBVWEBbQSSYM=";
 
   subPackages = [ "cmd/greenmask/" ];
 
