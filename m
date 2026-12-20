From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spinshare: 3.35.1 -> 3.47.0
Date: Sun, 20 Dec 2026 14:42:27 +0000
Message-ID: <605081.patch.2ef30d08c613@nixpkgs.nixlore.dev>
In-Reply-To: <605081@nixpkgs.nixlore.dev>
References: <605081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605081/commits/2ef30d08c6139c4ccfb0514717ed7ec683ce3644
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spinshare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spinshare/package.nix b/pkgs/by-name/sp/spinshare/package.nix
index 2a1d993f3961..c894303620cf 100644
--- a/pkgs/by-name/sp/spinshare/package.nix
+++ b/pkgs/by-name/sp/spinshare/package.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "spinshare";
-  version = "3.35.1";
+  version = "3.47.0";
 
   src = fetchurl {
     url = "https://github.com/SpinShare/client-next/releases/download/v${version}/SpinShare-${version}-x64.AppImage";
-    hash = "sha256-INAWYTzMCbtldkaruQFZN2CqkULbrSA6xzmb9IfvvCg=";
+    hash = "sha256-U9S3/1G3KFf2rTFdHvbeFFmY6eyI+Eu+u81bvkflPPs=";
   };
 
   appimageContents = appimageTools.extract {
