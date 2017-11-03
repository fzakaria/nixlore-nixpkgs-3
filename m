From: "Yellow Ghost" <ylwghst@onionmail.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] abiword: 3.0.1 -> 3.0.2
Date: Fri, 03 Nov 2017 14:44:20 +0000
Message-ID: <31194.patch.100583c7c8ce@nixpkgs.nixlore.dev>
In-Reply-To: <31194@nixpkgs.nixlore.dev>
References: <31194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31194/commits/100583c7c8ce05515d41d4495f38211e24dbb38f
X-GitHub-Login: ylwghst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/abiword/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/abiword/default.nix b/pkgs/applications/office/abiword/default.nix
index ca7847430d6a..6483702e8226 100644
--- a/pkgs/applications/office/abiword/default.nix
+++ b/pkgs/applications/office/abiword/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   patches = [
-  (fetchurl { url = https://gist.githubusercontent.com/ylwghst/f65fef2a751e81af57e2d64d40128247/raw/; sha256 = "1ni2sc7jhqafwkkjdwchdx56fv7rp91grxblravp2kymrf9j1add"; })
+    (fetchurl { url = https://gist.github.com/ylwghst/b28ef051980f41aca56df7a8affd9526/raw/; sha256 = "02p8kz02xm1197zcpzjs010mna9hxsbq5lwgxr8b7qhh9yxja7al"; })
   ];
 
   buildInputs =
