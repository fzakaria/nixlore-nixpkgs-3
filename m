From: "vimlinuz" <vimlinuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nightdiamond-cursors: 0-unstable-2026-05-11 -> 0-unstable-2026-12-04
Date: Fri, 04 Dec 2026 02:41:24 +0000
Message-ID: <597305.patch.9f28b12e3f4e@nixpkgs.nixlore.dev>
In-Reply-To: <597305@nixpkgs.nixlore.dev>
References: <597305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597305/commits/9f28b12e3f4e814d07b38e53a3c41f3d0889aacb
X-GitHub-Login: vimlinuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204024124.xpnyXO4Z6rM8RufB-C0MBIOQmh-nYj0GwANH7rL3cFE@z>

---
 pkgs/by-name/ni/nightdiamond-cursors/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nightdiamond-cursors/package.nix b/pkgs/by-name/ni/nightdiamond-cursors/package.nix
index 86b2d888498a..d5c1b9bdfb75 100644
--- a/pkgs/by-name/ni/nightdiamond-cursors/package.nix
+++ b/pkgs/by-name/ni/nightdiamond-cursors/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "nightdiamond-cursors";
-  version = "0-unstable-2026-05-11";
+  version = "0-unstable-2026-12-04";
 
   src = fetchFromGitHub {
     owner = "vimlinuz";
     repo = "NightDiamond-cursors";
-    rev = "49650765c3396ccee9ffb796608845d4660d5692";
-    hash = "sha256-Ue6dDvNMq1pGfzudt1O8h0pawfKj4FskTGLnpyEp0CM=";
+    rev = "1ae71acaf30e7352885e3997ec6b63e3addef549";
+    hash = "sha256-mUUV7QbN2tOYZqQzbQR68+vGHdfVkvYPetEgRUPERpE=";
   };
 
   installPhase = ''
