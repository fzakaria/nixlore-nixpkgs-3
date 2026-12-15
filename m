From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvm-libs: 23.20.1 -> 23.21.0
Date: Tue, 15 Dec 2026 09:04:13 +0000
Message-ID: <602698.patch.204890ad1c1f@nixpkgs.nixlore.dev>
In-Reply-To: <602698@nixpkgs.nixlore.dev>
References: <602698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602698/commits/204890ad1c1f006760df0894ef4aad629e09ed36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvm-libs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gv/gvm-libs/package.nix b/pkgs/by-name/gv/gvm-libs/package.nix
index a407fe38504b..4ffbb4203fc6 100644
--- a/pkgs/by-name/gv/gvm-libs/package.nix
+++ b/pkgs/by-name/gv/gvm-libs/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gvm-libs";
-  version = "23.20.1";
+  version = "23.21.0";
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "gvm-libs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fqSnGw8SW+LzNP6uIwAbZMFaxqlKPLyisVkC8+9cyEU=";
+    hash = "sha256-DHGaBnaWJAqhfrm+acHkael4D7MbBSR7JbAX4bWCykI=";
   };
 
   postPatch = ''
