From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] can-utils: 2025.01 -> 2026.12
Date: Mon, 28 Dec 2026 00:38:51 +0000
Message-ID: <608283.patch.357a6441a882@nixpkgs.nixlore.dev>
In-Reply-To: <608283@nixpkgs.nixlore.dev>
References: <608283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608283/commits/357a6441a882809ffae26b7f6d6eb7850f3179d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/can-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/can-utils/package.nix b/pkgs/by-name/ca/can-utils/package.nix
index 0ff4141bddd0..9eda650f87d2 100644
--- a/pkgs/by-name/ca/can-utils/package.nix
+++ b/pkgs/by-name/ca/can-utils/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "can-utils";
-  version = "2025.01";
+  version = "2026.12";
 
   src = fetchFromGitHub {
     owner = "linux-can";
     repo = "can-utils";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wum0hqPj3rCHHubNsOnj89tvrRQxoXrGQvZFcMKAGME=";
+    hash = "sha256-qjyJhOr7h11W/2I7BJqqfyM5XwZ1g45p+s3TZHvtkQo=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
