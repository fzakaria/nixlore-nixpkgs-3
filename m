From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pluto: 5.24.5 -> 5.24.7
Date: Wed, 25 Nov 2026 19:34:23 +0000
Message-ID: <593246.patch.666f68dc002b@nixpkgs.nixlore.dev>
In-Reply-To: <593246@nixpkgs.nixlore.dev>
References: <593246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593246/commits/666f68dc002b33478181fad7506395abb5139f88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/pluto/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/pluto/package.nix b/pkgs/by-name/pl/pluto/package.nix
index 4fff775b8615..c0f57b0abcb8 100644
--- a/pkgs/by-name/pl/pluto/package.nix
+++ b/pkgs/by-name/pl/pluto/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pluto";
-  version = "5.24.5";
+  version = "5.24.7";
 
   src = fetchFromGitHub {
     owner = "FairwindsOps";
     repo = "pluto";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-mxZxzFonMqdBAkWgZoHIhIGeVrTW2UJiBKKif5tWOGw=";
+    hash = "sha256-CbNm+xG/MpX/vlfJvoJANudAtMLEUfeDwI6Yb1MBxvA=";
   };
 
-  vendorHash = "sha256-GHgRHYLHTKePzvdsi55RrkUhuifoCmd4QkpQcxMmmNU=";
+  vendorHash = "sha256-kJZvddxYvZnvzGbHwJcblb07MKn866iLxtiQGbBB5UM=";
 
   ldflags = [
     "-w"
