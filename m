From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime-lua: 0-unstable-2026-11-29 -> 0-unstable-2026-12-14
Date: Wed, 16 Dec 2026 22:13:06 +0000
Message-ID: <603428.patch.350a55bbd9e9@nixpkgs.nixlore.dev>
In-Reply-To: <603428@nixpkgs.nixlore.dev>
References: <603428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603428/commits/350a55bbd9e993d10106c74327e2facf09578e31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-lua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librime-lua/package.nix b/pkgs/by-name/li/librime-lua/package.nix
index b5a21540b04f..b0f628219f6c 100644
--- a/pkgs/by-name/li/librime-lua/package.nix
+++ b/pkgs/by-name/li/librime-lua/package.nix
@@ -11,13 +11,13 @@ in
 
 stdenvNoCC.mkDerivation {
   pname = "librime-lua";
-  version = "0-unstable-2026-11-29";
+  version = "0-unstable-2026-12-14";
 
   src = fetchFromGitHub {
     owner = "hchunhui";
     repo = "librime-lua";
-    rev = "40a921789af817afbd8691a2f2a08b63812f1cc0";
-    hash = "sha256-pUQQlKGfCMre65FZhiTRg6oO4WeBluaJyXNlGAwHuFY=";
+    rev = "e4f42df4b6fe12c448926cf6d0a46fe594d92d9f";
+    hash = "sha256-zqfD3Ns4w9wmPI3PXbSfR/EN2Ji2yowBKRXsz3gUdGc=";
   };
 
   propagatedBuildInputs = [ lua ];
